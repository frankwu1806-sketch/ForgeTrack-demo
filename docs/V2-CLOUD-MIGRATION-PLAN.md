# ForgeTrack V2.0 Cloud Migration Plan

## Safety rules
- Keep the existing `main` branch and V1.2 GitHub Pages deployment unchanged.
- Work only on `feature/forgetrack-v2-cloud` until the cloud version passes review.
- Keep the original JSON backup unchanged; never import over production data without a verified backup.
- Never commit Supabase Secret keys or service_role keys. The browser may use only the Supabase project URL and publishable key.
- Do not alter existing RLS policies or database grants until the actual table schema and policies have been audited.

## Confirmed V1.2 application model
- Single-file HTML/CSS/JavaScript app.
- Local data key: `forgetrack_v1_data`.
- Local collections: `projects`, `samples`, `tests`, `issues`.
- Product detail history is nested under each project as `history[]`.
- Existing UI includes dashboard, projects, samples, tests, issues, JSON import/export.

## Confirmed backup inventory
- projects: 6
- samples: 1
- tests: 1
- issues: 1
- Preserve all records, including AA45, AR04, PA01 and ESG05-019, ESG05-011, ESG05-01.
- Preserve supplied dates as-is for initial migration. Flag ESG05-019 and ESG05-011 because start date 2027-01-21 is later than due date 2026-12-31; do not silently correct them.

## Existing Supabase objects reported by the project owner
- profiles
- projects
- samples
- test_records
- issues
- engineering_history
- design_revisions
- attachments

The exact columns, constraints, foreign keys, grants, and policies still require a read-only schema audit before writing application queries.

## Implementation sequence
1. Audit the live Supabase schema and RLS policies (read-only).
2. Map the V1.2 JSON shape to the existing Supabase tables. Resolve nested project history mapping without losing records.
3. Implement Supabase Auth UI and session handling in this feature branch.
4. Implement authenticated CRUD with explicit user ownership and RLS-compatible queries.
5. Add a one-time, duplicate-safe import workflow for the JSON backup.
6. Test with two separate accounts and verify read/write isolation.
7. Review and merge to main only after successful tests; then deploy.

## Current status
- Feature branch created from `main`.
- No production code, database rows, grants, or RLS policies have been changed.
