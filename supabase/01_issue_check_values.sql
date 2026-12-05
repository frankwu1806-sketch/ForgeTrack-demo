-- Read-only: inspect allowed CHECK constraints before migrating issue severity.
SELECT
  conname AS constraint_name,
  pg_get_constraintdef(oid) AS constraint_definition
FROM pg_constraint
WHERE conrelid = 'public.issues'::regclass
  AND contype = 'c'
ORDER BY conname;
