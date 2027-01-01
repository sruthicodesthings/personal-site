-- Read-only diagnostic. Safe to run in Supabase SQL Editor.
-- This does not change or delete anything.
select 'table' as check_type, to_jsonb(t) as details
from (select to_regclass('public.site_entries')::text as table_name) t
union all
select 'columns',to_jsonb(c)
from (select column_name,data_type,is_nullable from information_schema.columns where table_schema='public' and table_name='site_entries') c
union all
select 'policy',to_jsonb(p)
from (select policyname,cmd,roles,qual,with_check from pg_policies where schemaname='public' and tablename='site_entries') p
union all
select 'grant',to_jsonb(g)
from (select grantee,privilege_type from information_schema.role_table_grants where table_schema='public' and table_name='site_entries' and grantee in ('anon','authenticated')) g;
