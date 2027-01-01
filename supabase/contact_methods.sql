-- Run once in Supabase SQL Editor before using the updated contact form.
alter table public.visitor_messages alter column email drop not null;
alter table public.visitor_messages add column if not exists contact_method text;
alter table public.visitor_messages add column if not exists contact_handle text;
alter table public.visitor_messages add constraint visitor_contact_method_valid check(contact_method is null or contact_method in ('instagram','telegram','email'));
alter table public.visitor_messages add constraint visitor_contact_handle_length check(contact_handle is null or char_length(contact_handle) between 1 and 254);
-- Existing messages keep their original email values.
