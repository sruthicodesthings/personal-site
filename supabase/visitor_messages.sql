-- Run in Supabase SQL Editor to enable the private contact inbox.
create table if not exists public.visitor_messages (
 id uuid primary key default gen_random_uuid(),
 name text not null check (char_length(trim(name)) between 1 and 80),
 email text not null check (char_length(trim(email)) between 3 and 254),
 message text not null check (char_length(trim(message)) between 5 and 2000),
 created_at timestamptz not null default now()
);
alter table public.visitor_messages enable row level security;
revoke all on public.visitor_messages from anon, authenticated;
grant insert on public.visitor_messages to anon, authenticated;
grant select, delete on public.visitor_messages to authenticated;
drop policy if exists "visitors submit messages" on public.visitor_messages;
create policy "visitors submit messages" on public.visitor_messages
for insert to anon, authenticated with check (true);
-- Only the authenticated website owner can read or delete messages.
-- This version assumes the one existing account is the owner and sign-ups are disabled.
drop policy if exists "owner reads messages" on public.visitor_messages;
create policy "owner reads messages" on public.visitor_messages
for select to authenticated using (
 auth.uid() = (select id from auth.users order by created_at asc limit 1)
);
drop policy if exists "owner deletes messages" on public.visitor_messages;
create policy "owner deletes messages" on public.visitor_messages
for delete to authenticated using (
 auth.uid() = (select id from auth.users order by created_at asc limit 1)
);
-- Before public launch, add CAPTCHA and rate limiting to reduce spam.
