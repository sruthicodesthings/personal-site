alter table public.site_entries add column if not exists subcategory text;
alter table public.site_entries add column if not exists image_url text;
alter table public.site_entries add column if not exists tags text[] not null default '{}';
create index if not exists site_entries_collection_subcategory_idx on public.site_entries(collection,subcategory);
-- Images should be hosted at HTTPS URLs. Do not enter private or expiring links.
