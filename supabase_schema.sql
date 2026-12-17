-- Student Space: starter schema for Supabase
-- Run in Supabase Dashboard > SQL Editor. Review policies before production.

create table if not exists public.student_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  student_code text unique not null,
  full_name text not null,
  education_level text default 'ปวส.',
  department text,
  year_level text,
  email text,
  phone text,
  avatar_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.student_documents (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  file_name text not null,
  storage_path text not null unique,
  mime_type text,
  file_size bigint,
  document_category text default 'other',
  created_at timestamptz not null default now()
);

create table if not exists public.activity_logs (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  action text not null,
  description text,
  document_id uuid references public.student_documents(id) on delete set null,
  created_at timestamptz not null default now()
);

alter table public.student_profiles enable row level security;
alter table public.student_documents enable row level security;
alter table public.activity_logs enable row level security;

create policy "student reads own profile" on public.student_profiles
for select to authenticated using ((select auth.uid()) = id);
create policy "student inserts own profile" on public.student_profiles
for insert to authenticated with check ((select auth.uid()) = id);
create policy "student updates own profile" on public.student_profiles
for update to authenticated using ((select auth.uid()) = id)
with check ((select auth.uid()) = id);

create policy "student manages own documents" on public.student_documents
for all to authenticated using ((select auth.uid()) = owner_id)
with check ((select auth.uid()) = owner_id);
create policy "student reads own activity" on public.activity_logs
for select to authenticated using ((select auth.uid()) = owner_id);
create policy "student adds own activity" on public.activity_logs
for insert to authenticated with check ((select auth.uid()) = owner_id);

-- Create a PRIVATE Storage bucket named student-files in Dashboard > Storage.
-- Storage policies: restrict each student's folder to their auth.uid().
create policy "student uploads into own folder" on storage.objects
for insert to authenticated
with check (bucket_id = 'student-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "student reads own files" on storage.objects
for select to authenticated
using (bucket_id = 'student-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "student deletes own files" on storage.objects
for delete to authenticated
using (bucket_id = 'student-files' and (storage.foldername(name))[1] = (select auth.uid())::text);

-- Suggested object path: <auth.uid()>/<random-file-name>
