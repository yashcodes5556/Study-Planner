-- StudyFlow PostgreSQL schema + RLS. Run in Supabase SQL Editor.
-- Review existing table definitions before running on a database with valuable data.
create extension if not exists pgcrypto;

create table if not exists public.subjects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 120),
  difficulty text not null check (difficulty in ('Easy','Medium','Hard')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.exams (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.subjects(id) on delete cascade,
  date date not null,
  created_at timestamptz not null default now()
);

create table if not exists public.availability (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  weekday text not null check (weekday in ('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
  "start" time not null,
  "end" time not null,
  created_at timestamptz not null default now(),
  check ("start" < "end")
);

create table if not exists public.sessions (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  subject_id uuid not null references public.subjects(id) on delete cascade,
  date date not null,
  "start" time not null,
  "end" time not null,
  type text not null default 'Learning' check (type in ('Learning','Active Recall','Practice','Spaced Revision')),
  generated boolean not null default false,
  completed boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ("start" < "end")
);

create index if not exists subjects_owner_idx on public.subjects(owner_id);
create index if not exists exams_subject_date_idx on public.exams(subject_id,date);
create index if not exists availability_owner_weekday_idx on public.availability(owner_id,weekday);
create index if not exists sessions_owner_date_start_idx on public.sessions(owner_id,date,"start");
create index if not exists sessions_subject_idx on public.sessions(subject_id);

alter table public.subjects enable row level security;
alter table public.exams enable row level security;
alter table public.availability enable row level security;
alter table public.sessions enable row level security;

-- Recreate predictable policies. Existing same-named policies are replaced.
drop policy if exists "Users manage their own subjects" on public.subjects;
create policy "Users manage their own subjects" on public.subjects
for all to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Users manage exams of their own subjects" on public.exams;
create policy "Users manage exams of their own subjects" on public.exams
for all to authenticated
using (exists (select 1 from public.subjects s where s.id = exams.subject_id and s.owner_id = auth.uid()))
with check (exists (select 1 from public.subjects s where s.id = exams.subject_id and s.owner_id = auth.uid()));

drop policy if exists "Users manage their own availability" on public.availability;
create policy "Users manage their own availability" on public.availability
for all to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Users manage their own sessions" on public.sessions;
create policy "Users manage their own sessions" on public.sessions
for all to authenticated
using (auth.uid() = owner_id and exists (select 1 from public.subjects s where s.id = sessions.subject_id and s.owner_id = auth.uid()))
with check (auth.uid() = owner_id and exists (select 1 from public.subjects s where s.id = sessions.subject_id and s.owner_id = auth.uid()));

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.subjects, public.exams, public.availability, public.sessions to authenticated;
-- Intentionally no service-role key, database password, or anon-wide write grant in this script.
