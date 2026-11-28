-- Perluas kelas yang didukung sampai kelas VII SMP.
begin;
alter table public.profiles
  drop constraint profiles_grade_check,
  add constraint profiles_grade_check check (grade between 1 and 7);
alter table public.classes
  drop constraint classes_grade_check,
  add constraint classes_grade_check check (grade between 1 and 7);
alter table public.lessons
  drop constraint lessons_grade_check,
  drop constraint lessons_phase_check,
  drop constraint lessons_check,
  add constraint lessons_grade_check check (grade between 1 and 7),
  add constraint lessons_phase_check check (phase in ('A', 'B', 'C', 'D')),
  add constraint lessons_grade_phase_check
    check (phase = case when grade <= 2 then 'A' when grade <= 4 then 'B' when grade <= 6 then 'C' else 'D' end);


create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = '' as $$
declare v_grade smallint := 1; v_avatar text := 'fox'; v_name text;
begin
  if coalesce(new.raw_user_meta_data->>'grade', '') ~ '^[1-7]$' then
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
  if auth.uid() is null or private.my_role() is distinct from 'tutor' then raise exception 'Akses tutor diperlukan'; end if;
  if p_name is null or length(btrim(p_name)) not between 1 and 80 or p_grade is null or p_grade not between 1 and 7 then raise exception 'Nama dan tingkat kelas tidak valid'; end if;
  perform 1 from public.profiles where id=auth.uid() for update;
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
declare v_role text:=private.my_role(); v_id uuid; v_grade integer; v_content jsonb;
begin
  if v_role is null or v_role not in ('tutor','admin') then raise exception 'Akses editor diperlukan'; end if;
  if not private.valid_content(p_document->'content') or coalesce(p_document->>'grade','') !~ '^[1-7]$' then raise exception 'Konten atau tingkat materi tidak valid'; end if;
  v_grade:=(p_document->>'grade')::integer;
  v_content:=((p_document->'content') - 'reviewed_at' - 'reviewed_by') || jsonb_build_object('review_status','needs_teacher_review','editorial_notice','Draf materi; menunggu review guru sebelum publikasi.');
  if p_lesson_id is null then
    insert into public.lessons(subject_id,author_id,title,slug,grade,phase,chapter,difficulty,content)
      values((p_document->>'subject_id')::uuid,auth.uid(),btrim(p_document->>'title'),p_document->>'slug',v_grade,
        case when v_grade<=2 then 'A' when v_grade<=4 then 'B' when v_grade<=6 then 'C' else 'D' end,coalesce(p_document->>'chapter','Bab 1'),coalesce(p_document->>'difficulty','dasar'),v_content) returning id into v_id;
  else
    update public.lessons set subject_id=(p_document->>'subject_id')::uuid,title=btrim(p_document->>'title'),slug=p_document->>'slug',grade=v_grade,
      phase=case when v_grade<=2 then 'A' when v_grade<=4 then 'B' when v_grade<=6 then 'C' else 'D' end,chapter=coalesce(p_document->>'chapter','Bab 1'),difficulty=coalesce(p_document->>'difficulty','dasar'),content=v_content,status='draft'
      where id=p_lesson_id and (v_role='admin' or (author_id=auth.uid() and status='draft')) returning id into v_id;
    if v_id is null then raise exception 'Materi tidak tersedia untuk editor ini'; end if;
  end if;
  perform private.log_event('lesson.saved_draft',v_id);
  return v_id;
end $$;

commit;
