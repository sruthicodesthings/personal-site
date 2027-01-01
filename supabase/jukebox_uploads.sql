-- Run in Supabase SQL Editor. This keeps your existing tracks.
alter table public.music_tracks add column if not exists sort_order integer not null default 0;

-- The storage bucket is public so visitors can stream selected audio.
-- Do not upload commercial music without the required permission.
insert into storage.buckets (id,name,public,file_size_limit)
values ('jukebox-media','jukebox-media',true,20971520)
on conflict (id) do update set public=true,file_size_limit=20971520;

drop policy if exists "owner uploads jukebox files" on storage.objects;
create policy "owner uploads jukebox files" on storage.objects
for insert to authenticated with check (
 bucket_id='jukebox-media' and
 (storage.foldername(name))[1]=auth.uid()::text
);
-- Public buckets provide public file reads; uploaded files can be accessed
-- directly via their URLs regardless of the track's is_public setting.
