-- Run this in Supabase SQL Editor to enable per-user cloud sync.
create table if not exists public.study_plans (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.study_plans enable row level security;
drop policy if exists "Users can read their own study plan" on public.study_plans;
create policy "Users can read their own study plan" on public.study_plans for select using (auth.uid() = user_id);
drop policy if exists "Users can insert their own study plan" on public.study_plans;
create policy "Users can insert their own study plan" on public.study_plans for insert with check (auth.uid() = user_id);
drop policy if exists "Users can update their own study plan" on public.study_plans;
create policy "Users can update their own study plan" on public.study_plans for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
