-- pódio. | Supabase setup
-- Run this in Supabase SQL Editor.
create table if not exists public.workout_logs (
  user_id uuid not null references auth.users(id) on delete cascade,
  workout_id text not null,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, workout_id)
);
alter table public.workout_logs enable row level security;
drop policy if exists "Users can read own workout logs" on public.workout_logs;
create policy "Users can read own workout logs"
  on public.workout_logs for select
  to authenticated
  using (auth.uid() = user_id);
drop policy if exists "Users can insert own workout logs" on public.workout_logs;
create policy "Users can insert own workout logs"
  on public.workout_logs for insert
  to authenticated
  with check (auth.uid() = user_id);
drop policy if exists "Users can update own workout logs" on public.workout_logs;
create policy "Users can update own workout logs"
  on public.workout_logs for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
