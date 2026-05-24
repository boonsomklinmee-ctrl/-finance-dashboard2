create table if not exists entries (
  id uuid primary key default gen_random_uuid(),
  date date not null,
  title text not null,
  type text not null check (type in ('income', 'expense')),
  category text not null,
  amount numeric not null,
  note text,
  created_at timestamptz default now()
);

alter table entries enable row level security;

drop policy if exists "Allow public read entries" on entries;
drop policy if exists "Allow public insert entries" on entries;
drop policy if exists "Allow public delete entries" on entries;

create policy "Allow public read entries"
on entries for select
using (true);

create policy "Allow public insert entries"
on entries for insert
with check (true);

create policy "Allow public delete entries"
on entries for delete
using (true);
