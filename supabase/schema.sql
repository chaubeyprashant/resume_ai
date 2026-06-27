-- ResumeAI Supabase Schema
-- Run this in Supabase SQL Editor

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Profiles table
create table if not exists public.profiles (
  id uuid references auth.users on delete cascade primary key,
  email text,
  display_name text,
  is_premium boolean default false,
  ai_usage_today integer default 0,
  ai_usage_reset_date date default current_date,
  locale text default 'en',
  theme_mode text default 'system',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Resumes table
create table if not exists public.resumes (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users on delete cascade not null,
  title text not null default 'Untitled Resume',
  data jsonb not null default '{}'::jsonb,
  template_id text default 'modern',
  ats_score integer default 0,
  status text default 'active' check (status in ('active', 'archived')),
  version integer default 1,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Resume version history
create table if not exists public.resume_versions (
  id uuid primary key default uuid_generate_v4(),
  resume_id uuid references public.resumes on delete cascade not null,
  version integer not null,
  data jsonb not null,
  created_at timestamptz default now()
);

-- AI usage tracking
create table if not exists public.ai_usage_logs (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users on delete cascade not null,
  task_type text not null,
  tokens_used integer default 0,
  created_at timestamptz default now()
);

-- Cover letters
create table if not exists public.cover_letters (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users on delete cascade not null,
  resume_id uuid references public.resumes on delete set null,
  company_name text,
  position text,
  content text,
  created_at timestamptz default now()
);

-- Indexes
create index if not exists idx_resumes_user_id on public.resumes(user_id);
create index if not exists idx_resumes_updated_at on public.resumes(updated_at desc);
create index if not exists idx_ai_usage_user_id on public.ai_usage_logs(user_id);

-- Updated_at trigger
create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger profiles_updated_at
  before update on public.profiles
  for each row execute function public.handle_updated_at();

create trigger resumes_updated_at
  before update on public.resumes
  for each row execute function public.handle_updated_at();

-- Auto-create profile on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email)
  values (new.id, new.email);
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Row Level Security
alter table public.profiles enable row level security;
alter table public.resumes enable row level security;
alter table public.resume_versions enable row level security;
alter table public.ai_usage_logs enable row level security;
alter table public.cover_letters enable row level security;

-- Profiles policies
create policy "Users can view own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Users can update own profile"
  on public.profiles for update
  using (auth.uid() = id);

-- Resumes policies
create policy "Users can view own resumes"
  on public.resumes for select
  using (auth.uid() = user_id);

create policy "Users can insert own resumes"
  on public.resumes for insert
  with check (auth.uid() = user_id);

create policy "Users can update own resumes"
  on public.resumes for update
  using (auth.uid() = user_id);

create policy "Users can delete own resumes"
  on public.resumes for delete
  using (auth.uid() = user_id);

-- Resume versions policies
create policy "Users can view own resume versions"
  on public.resume_versions for select
  using (
    exists (
      select 1 from public.resumes
      where resumes.id = resume_versions.resume_id
      and resumes.user_id = auth.uid()
    )
  );

create policy "Users can insert own resume versions"
  on public.resume_versions for insert
  with check (
    exists (
      select 1 from public.resumes
      where resumes.id = resume_versions.resume_id
      and resumes.user_id = auth.uid()
    )
  );

-- AI usage policies
create policy "Users can view own ai usage"
  on public.ai_usage_logs for select
  using (auth.uid() = user_id);

create policy "Users can insert own ai usage"
  on public.ai_usage_logs for insert
  with check (auth.uid() = user_id);

-- Cover letters policies
create policy "Users can manage own cover letters"
  on public.cover_letters for all
  using (auth.uid() = user_id);

-- Storage bucket for PDF exports (run in Storage settings or via API)
-- insert into storage.buckets (id, name, public) values ('resume-exports', 'resume-exports', false);
