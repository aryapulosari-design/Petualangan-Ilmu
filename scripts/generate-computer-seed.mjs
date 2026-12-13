import { writeFile } from 'node:fs/promises'
import {
  computerSubject,
  computerLessons,
  computerQuestions,
} from '../frontend/src/content/computerSmpDraft.js'
import {
  pythonSubject,
  pythonLessons,
  pythonQuestions,
} from '../frontend/src/content/pythonSmpDraft.js'
import { seedId } from './generate-database-seed.mjs'

const python = process.argv.includes('--python')
const [subject, lessons, questions, filename, header, command] = python
  ? [
      pythonSubject,
      pythonLessons,
      pythonQuestions,
      'seed-pemrograman-smp.sql',
      'Pemrograman SMP, kelas VII–IX Fase D: 5 materi dan 25 soal draf per tingkat.',
      'db:seed:python',
    ]
  : [
      computerSubject,
      computerLessons,
      computerQuestions,
      'seed-komputer-smp.sql',
      'Komputer & Literasi Digital, kelas VII Fase D: 3 materi dan 15 soal draf.',
      'db:seed:computer',
    ]
const quote = (value) => `'${String(value).replaceAll("'", "''")}'`
const json = (value) => `${quote(JSON.stringify(value))}::jsonb`
const sql = [
  `-- ${header}`,
  `-- Regenerasi: npm run ${command}`,
  'begin;',
  `insert into public.subjects (id, name, slug, description)
values (${quote(seedId(subject.id))}, ${quote(subject.name)}, ${quote(subject.slug)}, ${quote(subject.description)})
on conflict do nothing;`,
]
if (!python) {
  sql.push(`create temporary table computer_smp_upgrade on commit drop as
select l.id from public.lessons l join public.subjects s on s.id = l.subject_id
where s.slug = 'komputer' and l.grade = 5 and l.id in (${lessons.map((lesson) => quote(seedId(lesson.id))).join(', ')});

do $$ begin
  if exists (
    select 1 from public.lessons l join pg_temp.computer_smp_upgrade u on u.id = l.id
    where l.status <> 'draft'
      or exists(select 1 from public.assignments a where a.lesson_id = l.id)
      or exists(select 1 from public.quiz_attempts a where a.lesson_id = l.id)
      or exists(select 1 from public.xp_events e where e.reference_id = l.id)
  ) then
    raise exception 'Selesaikan pemindahan materi Komputer yang pernah dipakai secara terpisah.';
  end if;
end $$;

update public.subjects set description = ${quote(subject.description)}
where slug = 'komputer' and description = 'Kenali perangkat, atur file, dan gunakan akun dengan aman.';`)
}
const upgradeLesson = python
  ? 'do nothing'
  : `(id) do update set title = excluded.title, slug = excluded.slug, grade = excluded.grade,
phase = excluded.phase, chapter = excluded.chapter, difficulty = excluded.difficulty,
duration = excluded.duration, content = excluded.content
where lessons.id in (select id from pg_temp.computer_smp_upgrade)`
const upgradeQuestion = python
  ? 'do nothing'
  : `(id) do update set prompt = excluded.prompt, options = excluded.options, status = 'draft'
where questions.lesson_id = excluded.lesson_id
  and questions.lesson_id in (select id from pg_temp.computer_smp_upgrade)`
const upgradeKey = python
  ? 'do nothing'
  : `(question_id) do update set correct_option = excluded.correct_option, explanation = excluded.explanation
where exists(select 1 from public.questions q join pg_temp.computer_smp_upgrade u on u.id = q.lesson_id
  where q.id = question_keys.question_id)`
for (const lesson of lessons) {
  sql.push(`insert into public.lessons (id, subject_id, title, slug, grade, phase, chapter, difficulty, duration, status, content)
select ${quote(seedId(lesson.id))}, id, ${quote(lesson.title)}, ${quote(lesson.slug)}, ${lesson.grade}, ${quote(lesson.phase)}, ${quote(lesson.chapter)}, ${quote(lesson.difficulty)}, ${lesson.duration}, 'draft', ${json(lesson.content)}
from public.subjects where slug = ${quote(subject.slug)}
on conflict ${upgradeLesson};`)
}
for (const question of questions) {
  const questionId = quote(seedId(question.id))
  sql.push(`insert into public.questions (id, lesson_id, prompt, options, difficulty, status)
select ${questionId}, id, ${quote(question.prompt)}, ${json(question.options)}, 'dasar', 'draft'
from public.lessons where id = ${quote(seedId(question.lesson_id))} and status = 'draft'
on conflict ${upgradeQuestion};`)
  sql.push(`insert into private.question_keys (question_id, correct_option, explanation)
select id, ${question.correct_option}, ${quote(question.explanation)}
from public.questions where id = ${questionId} and lesson_id = ${quote(seedId(question.lesson_id))} and status = 'draft'
on conflict ${upgradeKey};`)
}
sql.push('commit;', '')
await writeFile(new URL(`../database/${filename}`, import.meta.url), sql.join('\n'), 'utf8')
