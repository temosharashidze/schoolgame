-- QuizLab database schema: Supabase SQL Editor-ში გაუშვი მთლიანად.
create extension if not exists pgcrypto;

create table if not exists public.quizzes (
  id uuid primary key default gen_random_uuid(),
  teacher_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  subject text default 'სხვა',
  description text default '',
  time_limit integer not null default 30 check (time_limit >= 0),
  level text default 'საშუალო',
  questions jsonb not null check (jsonb_typeof(questions) = 'array' and jsonb_array_length(questions) > 0),
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.results (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  student_name text not null,
  score integer not null check (score >= 0),
  total integer not null check (total > 0),
  percentage integer not null check (percentage between 0 and 100),
  created_at timestamptz not null default now()
);

create index if not exists quizzes_teacher_id_idx on public.quizzes(teacher_id);
create index if not exists quizzes_published_created_idx on public.quizzes(is_published, created_at desc);
create index if not exists results_quiz_id_idx on public.results(quiz_id);

alter table public.quizzes enable row level security;
alter table public.results enable row level security;

drop policy if exists "Anyone can read published quizzes" on public.quizzes;
create policy "Anyone can read published quizzes" on public.quizzes
for select to anon, authenticated using (is_published = true or teacher_id = auth.uid());

drop policy if exists "Teachers can create own quizzes" on public.quizzes;
create policy "Teachers can create own quizzes" on public.quizzes
for insert to authenticated with check (teacher_id = auth.uid());

drop policy if exists "Teachers can update own quizzes" on public.quizzes;
create policy "Teachers can update own quizzes" on public.quizzes
for update to authenticated using (teacher_id = auth.uid()) with check (teacher_id = auth.uid());

drop policy if exists "Teachers can delete own quizzes" on public.quizzes;
create policy "Teachers can delete own quizzes" on public.quizzes
for delete to authenticated using (teacher_id = auth.uid());

drop policy if exists "Students can submit results for published quizzes" on public.results;
create policy "Students can submit results for published quizzes" on public.results
for insert to anon, authenticated with check (
  exists (select 1 from public.quizzes q where q.id = quiz_id and q.is_published = true)
);

drop policy if exists "Teachers can read results for own quizzes" on public.results;
create policy "Teachers can read results for own quizzes" on public.results
for select to authenticated using (
  exists (select 1 from public.quizzes q where q.id = quiz_id and q.teacher_id = auth.uid())
);

grant usage on schema public to anon, authenticated;
grant select on public.quizzes to anon, authenticated;
grant insert, update, delete on public.quizzes to authenticated;
grant insert on public.results to anon, authenticated;
grant select on public.results to authenticated;