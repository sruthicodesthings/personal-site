-- Repair site_entries grants without deleting data or changing RLS policies.
BEGIN;
GRANT USAGE ON SCHEMA public TO anon, authenticated;
REVOKE ALL PRIVILEGES ON TABLE public.site_entries FROM anon, authenticated;
GRANT SELECT ON TABLE public.site_entries TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.site_entries TO authenticated;
ALTER TABLE public.site_entries ENABLE ROW LEVEL SECURITY;
COMMIT;

-- Verify effective privileges:
SELECT grantee, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema='public'
AND table_name='site_entries'
AND grantee IN ('anon','authenticated')
ORDER BY grantee, privilege_type;
