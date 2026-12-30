-- Run in the Supabase SQL Editor. The API uses the service role key server-side only.
create table if not exists public.case_records (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.case_activity (
  id text primary key,
  case_id text not null references public.case_records(id) on delete cascade,
  action text not null,
  details text,
  created_at timestamptz not null default now()
);
create index if not exists case_activity_case_id_created_at_idx
  on public.case_activity (case_id, created_at desc);
-- Keep both tables private. The Express API should use SUPABASE_SERVICE_ROLE_KEY
-- in a server environment variable and must never expose that key to the browser.
 alter table public.case_records enable row level security;
 alter table public.case_activity enable row level security;
