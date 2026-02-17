# Supabase Security Audit (FlutterFlow Project)

## Scope audited

- Supabase client bootstrap and auth wiring in `lib/backend/supabase/supabase.dart` and `lib/auth/supabase_auth/*`.
- Generated table wrappers in `lib/backend/supabase/database/tables/*.dart`.
- Client-side table operations in UI widgets.

## Database tables in the generated schema

From the generated exports and table wrappers, the project currently models these tables:

1. `ai_insights`
2. `profiles`
3. `artist_members`
4. `catalog_metrics`
5. `asset_actions`
6. `artists`
7. `imports`
8. `tracks`

## Client-side query / write locations

The Flutter client uses the generated Supabase table wrappers directly from widgets.

### `profiles`
- `SELECT`: sign-in checks for existing profile by current user id.
- `INSERT`: sign-up flow inserts a profile row.

### `imports`
- `INSERT` + `UPDATE`: rights dashboard starts an import and updates status.
- `SELECT`: import history screen lists current user's imports.

### `tracks`
- `SELECT`: rights dashboard loads track list filtered by `user_id`.

### `asset_actions`
- `INSERT`: asset detail screen queues rights/licensing/protect actions.
- `SELECT`: rights dashboard and asset detail display action history.

## Key security findings

1. The app uses the public anon key from the client, so **RLS must be enabled and enforced on every table**.
2. Several writes in generated widget code do not consistently set ownership columns (`user_id` and/or `artist_id`) before insert.
3. Some reads filter by user in app code, but app-code filters are not a security boundary; policies must enforce ownership server-side.
4. Relationship tables (`artist_members`) and relational access (`asset_actions` via `tracks`) require EXISTS-based policies.

## Proposed ownership model for RLS

- User identity source: `auth.uid()`.
- Primary ownership columns where available: `user_id`.
- Shared artist access: user can access artist-owned data when they are present in `artist_members` for that `artist_id`.
- Derived access:
  - `asset_actions` is accessible only if the underlying `track` is accessible.
  - `ai_insights` can be accessed by direct `user_id` ownership or via owned `catalog_metrics` row.

## Migration

Use `supabase/migrations/20260217_artist_scoped_rls.sql`.

This migration:
- Enables and forces RLS on all 8 tables.
- Drops pre-existing same-name policies (idempotent rerun behavior).
- Creates `SELECT`, `INSERT`, `UPDATE`, `DELETE` policies per table to restrict access to owner/member scope.
