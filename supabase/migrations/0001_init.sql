-- 0001_init.sql — skema awal OrganisasiRapi (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.organizations (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  name text not null, slug text unique not null, description text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists organizations_owner_idx
  on public.organizations (owner_id, created_at desc);

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  organization_id uuid not null references public.organizations(id) on delete cascade, title text not null, starts_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists events_owner_idx
  on public.events (owner_id, created_at desc);

create table if not exists public.registrations (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  event_id uuid references public.events(id) on delete cascade, registrant_name text not null, registrant_contact text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists registrations_owner_idx
  on public.registrations (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.organizations enable row level security;

create policy "organizations owner select" on public.organizations
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "organizations owner insert" on public.organizations
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "organizations owner update" on public.organizations
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "organizations owner delete" on public.organizations
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.events enable row level security;

create policy "events owner select" on public.events
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "events owner insert" on public.events
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "events owner update" on public.events
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "events owner delete" on public.events
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.registrations enable row level security;

create policy "registrations owner select" on public.registrations
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "registrations owner insert" on public.registrations
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "registrations owner update" on public.registrations
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "registrations owner delete" on public.registrations
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
