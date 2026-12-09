# Study Planner — AI-Based Study Planner

## Current state
`index.html` is the existing Phase 5 frontend package. It includes the existing StudyFlow UI, weekly scheduler, subjects/exams, availability, session history, analytics and a basic Supabase authentication setup screen. It now includes Supabase sign-up/sign-in/sign-out and authenticated cloud synchronization for subjects, exams, availability and sessions. Local browser saves remain available; cloud sync starts after authentication. The supplied SQL schema must be applied and verified against the existing project before relying on cloud storage.

## Quick start (local)
1. Extract the ZIP.
2. Open `index.html` in Chrome.
3. The planner works in local browser storage. Use a local web server for a production-like environment and Supabase auth redirect testing.

## Supabase setup
1. In Supabase, open SQL Editor → New query.
2. Review `backend/supabase-schema-rls.sql` against your existing tables before running. Do not run destructive SQL or drop existing data.
3. Run the schema/policy SQL only after confirming it matches your existing schema. It creates/updates the four tables and RLS policies.
4. Confirm Data API exposes `public` and the four tables: subjects, exams, availability, sessions.
5. The supplied Project URL and public publishable key are prefilled in the Connect account modal. Verify they are correct; never enter a service-role key or database password.
6. Create an account or sign in. After authentication, StudyFlow loads existing cloud records; if the account has no subjects yet, it uploads the current local planner data as an initial migration. Subsequent local saves queue cloud upserts.
7. Confirm the four tables have the expected columns in `backend/supabase-schema-rls.sql`. If your existing schema differs, reconcile it before using cloud sync. Test with a throwaway account first.

## Security
- RLS must remain enabled on every user table.
- Browser code may contain only the public publishable/anon key, never service-role credentials.
- The SQL policies scope subjects/availability to owner_id and exams/sessions through their owned subject.

## Files
- `index.html` — existing Phase 5 website and basic Supabase auth foundation.
- `backend/supabase-schema-rls.sql` — baseline schema and RLS policies.
- `AI_BACKEND_INTEGRATION_PROMPT.txt` — detailed prompt for an AI coding tool to complete cloud CRUD, migration and verification.
- `.env.example` — safe placeholders only.
- `docs/STATUS.md` — honest implementation and test status.
