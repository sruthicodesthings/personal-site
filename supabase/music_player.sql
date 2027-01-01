-- Playable tracks are separate from your rated music catalogue.
create table if not exists public.music_tracks(
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 title text not null,
 artist text,
 album text,
 cover_url text,
 audio_url text not null,
 playlist text,
 is_public boolean not null default false,
 created_at timestamptz not null default now()
);
alter table public.music_tracks enable row level security;
revoke all on public.music_tracks from anon, authenticated;
grant select on public.music_tracks to anon;
grant select,insert,update,delete on public.music_tracks to authenticated;
drop policy if exists "public tracks and own tracks" on public.music_tracks;
create policy "public tracks and own tracks" on public.music_tracks for select using(is_public or owner_id=auth.uid());
drop policy if exists "track owner insert" on public.music_tracks;
create policy "track owner insert" on public.music_tracks for insert to authenticated with check(owner_id=auth.uid());
drop policy if exists "track owner update" on public.music_tracks;
create policy "track owner update" on public.music_tracks for update to authenticated using(owner_id=auth.uid()) with check(owner_id=auth.uid());
drop policy if exists "track owner delete" on public.music_tracks;
create policy "track owner delete" on public.music_tracks for delete to authenticated using(owner_id=auth.uid());
-- Add only audio URLs you have the rights to stream publicly.
