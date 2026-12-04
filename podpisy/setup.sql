-- Uruchom w Supabase: SQL Editor -> New query -> Run
create table if not exists public.fifa_night_signatures (
  room_id text not null,
  slot integer not null check (slot between 0 and 5),
  signature_data text not null,
  updated_at timestamptz not null default now(),
  primary key (room_id, slot)
);
alter table public.fifa_night_signatures enable row level security;

-- Dostęp jest ograniczony do unikalnego identyfikatora pokoju w linku certyfikatu.
create policy "FIFA NIGHT room read" on public.fifa_night_signatures
for select to anon using (room_id = 'ef17ec36-bb25-4421-8f05-e294b3c3f5ed');
create policy "FIFA NIGHT room insert" on public.fifa_night_signatures
for insert to anon with check (room_id = 'ef17ec36-bb25-4421-8f05-e294b3c3f5ed');
create policy "FIFA NIGHT room update" on public.fifa_night_signatures
for update to anon using (room_id = 'ef17ec36-bb25-4421-8f05-e294b3c3f5ed') with check (room_id = 'ef17ec36-bb25-4421-8f05-e294b3c3f5ed');
create policy "FIFA NIGHT room delete" on public.fifa_night_signatures
for delete to anon using (room_id = 'ef17ec36-bb25-4421-8f05-e294b3c3f5ed');

alter publication supabase_realtime add table public.fifa_night_signatures;
