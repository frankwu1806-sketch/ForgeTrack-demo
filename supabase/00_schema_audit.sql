-- ForgeTrack V2.0: read-only schema audit
-- Run in Supabase SQL Editor. This script does not change data, grants, or policies.

-- 1) Columns, data types, nullability, defaults
SELECT
  table_name,
  ordinal_position,
  column_name,
  data_type,
  is_nullable,
  column_default
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
    'profiles', 'projects', 'samples', 'test_records',
    'issues', 'engineering_history', 'design_revisions', 'attachments'
  )
ORDER BY table_name, ordinal_position;

-- 2) Primary keys, foreign keys, and unique constraints
SELECT
  tc.table_name,
  tc.constraint_name,
  tc.constraint_type,
  kcu.column_name,
  ccu.table_name AS foreign_table_name,
  ccu.column_name AS foreign_column_name
FROM information_schema.table_constraints tc
LEFT JOIN information_schema.key_column_usage kcu
  ON tc.constraint_name = kcu.constraint_name
 AND tc.constraint_schema = kcu.constraint_schema
LEFT JOIN information_schema.constraint_column_usage ccu
  ON ccu.constraint_name = tc.constraint_name
 AND ccu.constraint_schema = tc.constraint_schema
WHERE tc.table_schema = 'public'
  AND tc.table_name IN (
    'profiles', 'projects', 'samples', 'test_records',
    'issues', 'engineering_history', 'design_revisions', 'attachments'
  )
ORDER BY tc.table_name, tc.constraint_type, tc.constraint_name, kcu.ordinal_position;

-- 3) RLS status
SELECT
  c.relname AS table_name,
  c.relrowsecurity AS rls_enabled,
  c.relforcerowsecurity AS rls_forced
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'public'
  AND c.relname IN (
    'profiles', 'projects', 'samples', 'test_records',
    'issues', 'engineering_history', 'design_revisions', 'attachments'
  )
ORDER BY c.relname;

-- 4) Existing RLS policies
SELECT
  schemaname, tablename, policyname, permissive, roles, cmd,
  qual AS using_condition,
  with_check AS check_condition
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename IN (
    'profiles', 'projects', 'samples', 'test_records',
    'issues', 'engineering_history', 'design_revisions', 'attachments'
  )
ORDER BY tablename, policyname;
