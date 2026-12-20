create table if not exists public.kc_events (id uuid primary key default gen_random_uuid(), created_at timestamptz not null default now(), kind text not null check (kind in ('res','order','guest')), payload jsonb not null);
create table if not exists public.kc_devices (endpoint text primary key, subscription jsonb not null);
alter table public.kc_events enable row level security;
alter table public.kc_devices enable row level security;
revoke all on public.kc_events, public.kc_devices from anon, authenticated;

alter table public.kc_events add column if not exists status text not null default 'new';
create index if not exists kc_events_kind_created_idx on public.kc_events(kind,created_at desc);
