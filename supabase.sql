-- Ironlog database setup. Paste this whole file into Supabase → SQL Editor → New query → Run.
-- One table holds each user's documents (account settings, routines, workout logs per year, weigh-ins).

create table if not exists public.kv (
  user_id    uuid        not null references auth.users(id) on delete cascade,
  key        text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

-- Row-level security: every user can only see and change their own rows.
alter table public.kv enable row level security;

drop policy if exists "read own"   on public.kv;
drop policy if exists "insert own" on public.kv;
drop policy if exists "update own" on public.kv;
drop policy if exists "delete own" on public.kv;

create policy "read own"   on public.kv for select using (auth.uid() = user_id);
create policy "insert own" on public.kv for insert with check (auth.uid() = user_id);
create policy "update own" on public.kv for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "delete own" on public.kv for delete using (auth.uid() = user_id);
