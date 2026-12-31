-- TaskPlanner: private per-user planner storage
-- Run this in the Supabase SQL Editor.

create table if not exists public.planner_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"tasks":[],"goals":[],"projects":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.planner_data enable row level security;

-- Allow signed-in users to access the table; row-level security below
-- restricts each user to their own row.
grant select, insert, update on public.planner_data to authenticated;

drop policy if exists "Users can read their own planner data" on public.planner_data;
create policy "Users can read their own planner data"
  on public.planner_data for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own planner data" on public.planner_data;
create policy "Users can insert their own planner data"
  on public.planner_data for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own planner data" on public.planner_data;
create policy "Users can update their own planner data"
  on public.planner_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Enable database change events so signed-in devices can receive updates.
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'planner_data'
  ) then
    alter publication supabase_realtime add table public.planner_data;
  end if;
end
$$;
