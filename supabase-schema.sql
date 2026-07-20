-- New Leaf – Supabase-Schema
-- Einmalig im SQL-Editor deines Supabase-Projekts ausführen (siehe README).

create table if not exists public.days (
  user_id    uuid not null references auth.users (id) on delete cascade,
  day        date not null,
  data       jsonb not null,
  updated_at timestamptz not null,
  primary key (user_id, day)
);

create table if not exists public.goals (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null
);

-- RLS: Jeder Nutzer sieht und ändert ausschließlich seine eigenen Zeilen.
alter table public.days enable row level security;
alter table public.goals enable row level security;

create policy "Eigene Tage" on public.days
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "Eigene Ziele" on public.goals
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
