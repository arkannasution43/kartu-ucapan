create table if not exists public.shared_cards (
  id text primary key check (id ~ '^[A-Za-z0-9_-]{12}$'),
  encrypted_payload text not null,
  created_at timestamptz not null default now()
);

alter table public.shared_cards
  drop constraint if exists shared_cards_encrypted_payload_check;

alter table public.shared_cards enable row level security;

grant usage on schema public to anon;
grant select, insert on public.shared_cards to anon;

drop policy if exists public_read_encrypted_shared_cards on public.shared_cards;
create policy public_read_encrypted_shared_cards
  on public.shared_cards for select to anon
  using (true);

drop policy if exists public_insert_encrypted_shared_cards on public.shared_cards;
create policy public_insert_encrypted_shared_cards
  on public.shared_cards for insert to anon
  with check (true);
