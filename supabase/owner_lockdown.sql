-- Run in the Supabase SQL Editor for your personal-site project.
-- Replace the email below with the exact email of your existing Supabase Auth user.
create table if not exists public.site_owners (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.site_owners enable row level security;
drop policy if exists "owner reads self" on public.site_owners;
create policy "owner reads self" on public.site_owners for select to authenticated using (user_id = auth.uid());
insert into public.site_owners(user_id)
select id from auth.users where lower(email)=lower('REPLACE_WITH_YOUR_EMAIL')
on conflict do nothing;

drop policy if exists "owner insert" on public.site_entries;
drop policy if exists "owner update" on public.site_entries;
drop policy if exists "owner delete" on public.site_entries;
drop policy if exists "only site owner inserts" on public.site_entries;
drop policy if exists "only site owner updates" on public.site_entries;
drop policy if exists "only site owner deletes" on public.site_entries;
create policy "only site owner inserts" on public.site_entries
for insert to authenticated with check (
 owner_id=auth.uid() and exists(select 1 from public.site_owners where user_id=auth.uid())
);
create policy "only site owner updates" on public.site_entries
for update to authenticated using (
 owner_id=auth.uid() and exists(select 1 from public.site_owners where user_id=auth.uid())
) with check (
 owner_id=auth.uid() and exists(select 1 from public.site_owners where user_id=auth.uid())
);
create policy "only site owner deletes" on public.site_entries
for delete to authenticated using (
 owner_id=auth.uid() and exists(select 1 from public.site_owners where user_id=auth.uid())
);
-- Confirm one owner was added:
select count(*) as approved_owner_count from public.site_owners;
