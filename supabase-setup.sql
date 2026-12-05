-- Run once in the Supabase SQL Editor.
-- Stores one private calculator payload per signed-in user. RLS prevents cross-user reads/writes.
create table if not exists public.income_tax_tracker_sync (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  updated_at timestamptz not null default now()
);

alter table public.income_tax_tracker_sync enable row level security;
revoke all on public.income_tax_tracker_sync from anon;
grant select, insert, update on public.income_tax_tracker_sync to authenticated;

drop policy if exists "Users manage their own tax tracker" on public.income_tax_tracker_sync;
create policy "Users manage their own tax tracker"
on public.income_tax_tracker_sync
for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);
