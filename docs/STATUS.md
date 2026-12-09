# StudyFlow status

## Implemented in this build
- Phase 1–5 frontend: Weekly Plan, Subjects & Exams, Availability, scheduler, Session History and analytics.
- Supabase JS v2 client configuration using the user-provided public publishable key and project URL.
- Sign-up, sign-in, sign-out and session restore.
- Authenticated cloud read/upsert synchronization for subjects, exams, availability and sessions.
- Initial local-to-cloud upload when a newly authenticated account has no subject records.
- Local browser storage remains enabled as an offline/local persistence layer.
- Existing SQL schema and RLS policies are included in `backend/supabase-schema-rls.sql`.

## Checks completed here
- Inline JavaScript syntax check with `node --check`: passed.
- Duplicate HTML ID check: pending separate browser validation.

## Still requires a real Supabase/browser test
- Apply or reconcile `backend/supabase-schema-rls.sql` with the actual project table definitions.
- Confirm sign-up email settings and sign-in with a real account.
- Verify all four tables accept the expected columns and data types.
- Test RLS isolation with two separate accounts.
- Test initial migration, subsequent updates, deletes, refresh and offline behavior.
- Configure redirect URLs if hosted authentication requires them.
- Deploy and verify the public website URL.

## Important
The browser contains only the public publishable key. Never add a service-role key or database password. A successful JavaScript syntax check does not prove that the remote database schema, RLS policies, credentials or deployment are correct.
