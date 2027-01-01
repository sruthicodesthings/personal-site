-- Run once in Supabase SQL Editor to enable editing existing entries.
-- Works with the current single-account setup.
drop policy if exists "owner update" on public.site_entries;
create policy "owner update" on public.site_entries
for update to authenticated
using (owner_id = auth.uid())
with check (owner_id = auth.uid());
