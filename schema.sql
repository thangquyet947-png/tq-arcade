-- VibePlay database schema for Supabase
-- Run this entire file in Supabase Dashboard > SQL Editor.

create extension if not exists pgcrypto;

create table if not exists public.games (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 40),
  category text not null check (category in ('Mô phỏng', 'Giải trí', 'Chiến thuật')),
  description text not null check (char_length(description) between 1 and 110),
  url text not null check (url ~ '^https?://'),
  gradient text not null default 'from-slate-800 to-slate-950',
  badge text,
  created_at timestamptz not null default now()
);

create table if not exists public.vibeplay_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.games enable row level security;
alter table public.vibeplay_admins enable row level security;

-- Anyone can view the public game catalog.
drop policy if exists "Public can read games" on public.games;
create policy "Public can read games"
  on public.games for select
  to anon, authenticated
  using (true);

-- Only a user explicitly listed in vibeplay_admins can change games.
drop policy if exists "VibePlay admins can insert games" on public.games;
create policy "VibePlay admins can insert games"
  on public.games for insert
  to authenticated
  with check (exists (
    select 1 from public.vibeplay_admins a where a.user_id = (select auth.uid())
  ));

drop policy if exists "VibePlay admins can update games" on public.games;
create policy "VibePlay admins can update games"
  on public.games for update
  to authenticated
  using (exists (
    select 1 from public.vibeplay_admins a where a.user_id = (select auth.uid())
  ))
  with check (exists (
    select 1 from public.vibeplay_admins a where a.user_id = (select auth.uid())
  ));

drop policy if exists "VibePlay admins can delete games" on public.games;
create policy "VibePlay admins can delete games"
  on public.games for delete
  to authenticated
  using (exists (
    select 1 from public.vibeplay_admins a where a.user_id = (select auth.uid())
  ));

-- A signed-in user can only see their own admin row.
drop policy if exists "Admins can read their own admin record" on public.vibeplay_admins;
create policy "Admins can read their own admin record"
  on public.vibeplay_admins for select
  to authenticated
  using (user_id = (select auth.uid()));

-- No client-side insert/update/delete policies exist for vibeplay_admins.
-- Add/remove administrators manually in the Supabase SQL Editor only.

grant select on public.games to anon, authenticated;
grant insert, update, delete on public.games to authenticated;
grant select on public.vibeplay_admins to authenticated;

-- Seed the two sample entries from the original VibePlay page.
-- These example.github.io URLs are placeholders from the original file; replace them in Admin.
insert into public.games (title, category, description, url, gradient, badge)
select 'Atelier Khởi Nghiệp 2D', 'Mô phỏng',
       'Tự lập thương hiệu thời trang, bày váy lên kệ và mở rộng chi nhánh 8 quốc gia.',
       'https://example.github.io/atelier-khoi-nghiep/',
       'from-amber-600 to-rose-700', 'Mới nhất'
where not exists (select 1 from public.games where title = 'Atelier Khởi Nghiệp 2D');

insert into public.games (title, category, description, url, gradient, badge)
select 'Game Số 2 (Mẫu)', 'Giải trí',
       'Bấm vào trang Admin để thay bằng link game thật của bạn.',
       'https://example.github.io/game-2/',
       'from-emerald-600 to-teal-800', 'Sắp ra mắt'
where not exists (select 1 from public.games where title = 'Game Số 2 (Mẫu)');
