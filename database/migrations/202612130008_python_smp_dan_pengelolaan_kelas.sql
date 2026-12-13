begin;

alter table public.profiles drop constraint profiles_grade_check,
  add constraint profiles_grade_check check (grade between 1 and 9);
alter table public.classes drop constraint classes_grade_check,
  add constraint classes_grade_check check (grade between 1 and 9),
  drop constraint classes_tutor_id_fkey,
  add constraint classes_tutor_id_fkey foreign key (tutor_id) references public.profiles(id) on delete restrict;
alter table public.lessons drop constraint lessons_grade_check,
  add constraint lessons_grade_check check (grade between 1 and 9);

create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = '' as $$
declare v_grade smallint := 1; v_avatar text := 'fox'; v_name text;
begin
  if coalesce(new.raw_user_meta_data->>'grade', '') ~ '^[1-9]$' then
    v_grade := (new.raw_user_meta_data->>'grade')::smallint;
  end if;
  if new.raw_user_meta_data->>'avatar' in ('fox','panda','rabbit','tiger','kiki','momo','piko') then
    v_avatar := new.raw_user_meta_data->>'avatar';
  end if;
  v_name := left(coalesce(nullif(btrim(new.raw_user_meta_data->>'display_name'), ''), 'Petualang Cilik'), 24);
  insert into public.profiles (id, display_name, role, grade, avatar)
    values (new.id, v_name, 'student', v_grade, v_avatar);
  return new;
end $$;

create or replace function public.create_class(p_name text,p_grade integer) returns jsonb
language plpgsql security definer set search_path='' as $$
declare v_class public.classes; v_code text; v_try integer;
begin
  perform 1 from public.profiles where id=auth.uid() and role='tutor' for update;
  if not found then raise exception 'Akses tutor diperlukan'; end if;
  if p_name is null or length(btrim(p_name)) not between 1 and 80 or p_grade is null
    or p_grade not between 1 and 9 then raise exception 'Nama dan tingkat kelas tidak valid'; end if;
  if (select count(*) from public.classes where tutor_id=auth.uid())>=100 then raise exception 'Batas jumlah kelas tercapai'; end if;
  for v_try in 1..10 loop
    v_code:=upper(substr(replace(gen_random_uuid()::text,'-',''),1,6));
    insert into public.classes(tutor_id,name,grade,join_code) values(auth.uid(),btrim(p_name),p_grade,v_code)
      on conflict(join_code) do nothing returning * into v_class;
    if v_class.id is not null then
      perform private.log_event('class.created',v_class.id);
      return to_jsonb(v_class);
    end if;
  end loop;
  raise exception 'Kode kelas belum dapat dibuat. Coba lagi';
end $$;

create or replace function public.save_lesson(p_document jsonb,p_lesson_id uuid default null) returns uuid
language plpgsql security definer set search_path='' as $$
declare v_role text:=private.my_role(); v_id uuid; v_grade integer; v_phase text; v_subject uuid; v_content jsonb;
begin
  if v_role is null or v_role not in ('tutor','admin') then raise exception 'Akses editor diperlukan'; end if;
  if not private.valid_content(p_document->'content') or coalesce(p_document->>'grade','') !~ '^[1-9]$' then raise exception 'Konten atau tingkat materi tidak valid'; end if;
  v_grade:=(p_document->>'grade')::integer;
  v_phase:=case when v_grade<=2 then 'A' when v_grade<=4 then 'B' when v_grade<=6 then 'C' else 'D' end;
  v_subject:=(p_document->>'subject_id')::uuid;
  if not exists(select 1 from public.subjects s where s.id=v_subject
    and (s.slug in ('komputer','pemrograman-smp'))=(v_grade>=7)) then
    raise exception 'Pilih mata pelajaran sesuai jenjang';
  end if;
  v_content:=((p_document->'content') - 'reviewed_at' - 'reviewed_by') || jsonb_build_object('review_status','needs_teacher_review','editorial_notice','Draf materi; menunggu review guru sebelum publikasi.');
  if p_lesson_id is null then
    insert into public.lessons(subject_id,author_id,title,slug,grade,phase,chapter,difficulty,content)
      values(v_subject,auth.uid(),btrim(p_document->>'title'),p_document->>'slug',v_grade,
        v_phase,coalesce(p_document->>'chapter','Bab 1'),coalesce(p_document->>'difficulty','dasar'),v_content) returning id into v_id;
  else
    update public.lessons set subject_id=v_subject,title=btrim(p_document->>'title'),slug=p_document->>'slug',grade=v_grade,
      phase=v_phase,chapter=coalesce(p_document->>'chapter','Bab 1'),difficulty=coalesce(p_document->>'difficulty','dasar'),content=v_content,status='draft'
      where id=p_lesson_id and (v_role='admin' or (author_id=auth.uid() and status='draft')) returning id into v_id;
    if v_id is null then raise exception 'Materi tidak tersedia untuk editor ini'; end if;
  end if;
  perform private.log_event('lesson.saved_draft',v_id);
  return v_id;
end $$;

create index assignments_lesson_due_idx on public.assignments(lesson_id, due_at);

-- Kunci baris katalog sampai tugas tersimpan agar materi tidak tertarik bersamaan.
create function private.check_assignment_lesson() returns trigger
language plpgsql set search_path='' as $$
begin
  perform 1 from public.lessons l join public.subjects s on s.id=l.subject_id
    join public.classes c on c.id=new.class_id and c.grade=l.grade
    where l.id=new.lesson_id and l.status='published' and s.is_active
      and (tg_op='UPDATE' or (s.slug in ('komputer','pemrograman-smp'))=(l.grade>=7))
    for share of l,s;
  if not found then raise exception 'Materi terbit dan aktif dengan tingkat yang sesuai diperlukan'; end if;
  return new;
end $$;

create trigger assignment_requires_visible_lesson before insert or update of due_at on public.assignments
for each row execute function private.check_assignment_lesson();

create function private.keep_assigned_lesson_visible() returns trigger
language plpgsql set search_path='' as $$
begin
  if tg_table_name='lessons' then
    if exists(select 1 from public.assignments where lesson_id=old.id and due_at>=now()) then
      raise exception 'Materi masih dipakai tugas aktif. Tunggu sampai tenggat tugas selesai.';
    end if;
  elsif exists(select 1 from public.lessons l join public.assignments a on a.lesson_id=l.id
      where l.subject_id=old.id and a.due_at>=now()) then
    raise exception 'Mata pelajaran masih dipakai tugas aktif.';
  end if;
  return new;
end $$;

create trigger keep_assigned_lesson_visible before update on public.lessons for each row
when (old.status='published' and (new.status<>'published' or new.subject_id<>old.subject_id or new.grade<>old.grade or new.slug<>old.slug))
execute function private.keep_assigned_lesson_visible();
create trigger keep_assigned_subject_visible before update on public.subjects for each row
when (old.is_active and not new.is_active) execute function private.keep_assigned_lesson_visible();

create function public.update_assignment(p_id uuid,p_title text,p_instructions text,p_due_at timestamptz) returns void
language plpgsql security definer set search_path='' as $$
begin
  if private.my_role() is distinct from 'tutor' then raise exception 'Akses tutor diperlukan'; end if;
  perform 1 from public.classes c join public.assignments a on a.class_id=c.id
    where a.id=p_id and c.tutor_id=auth.uid() for share of c;
  if not found then raise exception 'Tugas tidak tersedia untuk tutor ini'; end if;
  if p_due_at is null or p_due_at<=now() then raise exception 'Tenggat harus berada di masa depan'; end if;
  update public.assignments set title=btrim(p_title),instructions=btrim(p_instructions),due_at=p_due_at where id=p_id;
  perform private.log_event('assignment.updated',p_id);
end $$;

create policy classes_admin_read on public.classes for select to authenticated
  using ((select private.my_role())='admin');

create function public.transfer_class(p_class_id uuid,p_tutor_id uuid) returns void
language plpgsql security definer set search_path='' as $$
begin
  if private.my_role() is distinct from 'admin' then raise exception 'Akses admin diperlukan'; end if;
  perform 1 from public.profiles where id=p_tutor_id and role='tutor' for update;
  if not found then raise exception 'Pilih akun tutor yang aktif'; end if;
  if (select count(*) from public.classes where tutor_id=p_tutor_id)>=100 then raise exception 'Batas jumlah kelas tutor tercapai'; end if;
  update public.classes set tutor_id=p_tutor_id where id=p_class_id and tutor_id<>p_tutor_id;
  if not found then raise exception 'Pilih kelas dan tutor pengganti yang berbeda'; end if;
  perform private.log_event('class.transferred',p_class_id);
end $$;

create function public.revoke_tutor(p_user_id uuid) returns void
language plpgsql security definer set search_path='' as $$
begin
  if private.my_role() is distinct from 'admin' then raise exception 'Akses admin diperlukan'; end if;
  perform 1 from public.profiles where id=p_user_id and role='tutor' for update;
  if not found then raise exception 'Pilih akun tutor yang aktif'; end if;
  if exists(select 1 from public.classes where tutor_id=p_user_id) then raise exception 'Pindahkan kelas tutor terlebih dahulu'; end if;
  update public.profiles set role='student' where id=p_user_id;
  perform private.log_event('profile.tutor_revoked',p_user_id);
end $$;

revoke all on function private.check_assignment_lesson(),private.keep_assigned_lesson_visible() from public,anon,authenticated;
revoke all on function public.update_assignment(uuid,text,text,timestamptz),public.transfer_class(uuid,uuid),public.revoke_tutor(uuid) from public,anon,authenticated;
grant execute on function public.update_assignment(uuid,text,text,timestamptz),public.transfer_class(uuid,uuid),public.revoke_tutor(uuid) to authenticated;

commit;
