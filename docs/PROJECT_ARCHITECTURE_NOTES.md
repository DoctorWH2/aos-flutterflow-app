# FlutterFlow Project Architecture Notes

This document summarizes the generated FlutterFlow app structure:

- `lib/main.dart`: app bootstrap, Supabase initialization, theme setup, app-level provider, and `GoRouter` wiring.
- `lib/flutter_flow/nav/nav.dart`: routing table, route wrappers (`FFRoute`), auth redirect behavior, transition metadata.
- `lib/app_state.dart`: global app state (`FFAppState`) singleton exposed via `provider`.
- `lib/auth/supabase_auth/*`: auth manager and auth-state stream wrappers around `supabase_flutter`.
- `lib/backend/supabase/*`: Supabase initialization and generated database table/row wrappers.
- `lib/pages/*`, `lib/components/*`, and top-level feature folders (for example `artist_home_dashboard/`): generated page/component widgets and models.
- `lib/custom_code/actions/*`: custom FlutterFlow actions.
- `lib/flutter_flow/*`: shared FlutterFlow runtime utilities, theme, widgets, nav serialization, model lifecycle helpers.

## Routing

`GoRouter` is created in `createRouter` with a root `_initialize` route and nested generated page routes. Every route uses `FFRoute.toRoute`, which applies:

1. Redirect checks for stored redirect locations.
2. Optional auth guard (`requireAuth`) behavior.
3. Async route parameter resolution.
4. Optional page transition metadata.

Each page widget usually declares static `routeName` and `routePath`, then is registered in `lib/flutter_flow/nav/nav.dart`.

## State

There are two main state layers:

- **Auth/app boot state**: `AppStateNotifier` tracks current auth user, splash/loading state, and redirect data for auth flows.
- **Global mutable app state**: `FFAppState` singleton (`ChangeNotifier`) for app-wide values.

Page/component local state uses generated `FlutterFlowModel` classes and `createModel`/`wrapWithModel` helpers.

## Supabase

Supabase integration is centralized in:

- `SupaFlow.initialize()` in `lib/backend/supabase/supabase.dart` (URL, anon key, auth flow options).
- Auth wrappers in `lib/auth/supabase_auth/` for sign in/up, reset password, current user, and auth-state streams.
- Generated typed table wrappers in `lib/backend/supabase/database/tables/*.dart` used by widgets via methods like `queryRows`, `insert`, `update`, and `delete`.
