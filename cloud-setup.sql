-- Optional Supabase database foundation; frontend not connected.
create table if not exists public.lifeos_records (
 user_id uuid not null references auth.users(id) on delete cascade,
 module text not null, record_id text not null, payload jsonb not null,
 updated_at timestamptz not null default now(),
 primary key(user_id,module,record_id)
);
alter table public.lifeos_records enable row level security;
create policy "own records" on public.lifeos_records for all to authenticated
using (auth.uid() = user_id) with check (auth.uid() = user_id);
