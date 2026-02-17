-- Artist-scoped Row Level Security policies
-- Generated for FlutterFlow AOS Admin app.

begin;

-- 1) Ensure RLS is enabled on all modeled tables.
alter table public.ai_insights enable row level security;
alter table public.profiles enable row level security;
alter table public.artist_members enable row level security;
alter table public.catalog_metrics enable row level security;
alter table public.asset_actions enable row level security;
alter table public.artists enable row level security;
alter table public.imports enable row level security;
alter table public.tracks enable row level security;

-- Force table owners to obey RLS too (recommended for defense-in-depth).
alter table public.ai_insights force row level security;
alter table public.profiles force row level security;
alter table public.artist_members force row level security;
alter table public.catalog_metrics force row level security;
alter table public.asset_actions force row level security;
alter table public.artists force row level security;
alter table public.imports force row level security;
alter table public.tracks force row level security;

-- 2) Helper function to check artist membership.
create or replace function public.is_artist_member(p_artist_id text)
returns boolean
language sql
stable
as $$
  select exists (
    select 1
    from public.artist_members am
    where am.artist_id = p_artist_id
      and am.user_id = auth.uid()::text
  );
$$;

-- 3) Drop same-name policies if rerunning migration.
drop policy if exists "profiles_select_own" on public.profiles;
drop policy if exists "profiles_insert_own" on public.profiles;
drop policy if exists "profiles_update_own" on public.profiles;
drop policy if exists "profiles_delete_own" on public.profiles;

drop policy if exists "artist_members_select_own_memberships" on public.artist_members;
drop policy if exists "artist_members_insert_self" on public.artist_members;
drop policy if exists "artist_members_update_self" on public.artist_members;
drop policy if exists "artist_members_delete_self" on public.artist_members;

drop policy if exists "artists_select_member" on public.artists;
drop policy if exists "artists_insert_member" on public.artists;
drop policy if exists "artists_update_member" on public.artists;
drop policy if exists "artists_delete_member" on public.artists;

drop policy if exists "tracks_select_owner_or_member" on public.tracks;
drop policy if exists "tracks_insert_owner_or_member" on public.tracks;
drop policy if exists "tracks_update_owner_or_member" on public.tracks;
drop policy if exists "tracks_delete_owner_or_member" on public.tracks;

drop policy if exists "imports_select_own" on public.imports;
drop policy if exists "imports_insert_own" on public.imports;
drop policy if exists "imports_update_own" on public.imports;
drop policy if exists "imports_delete_own" on public.imports;

drop policy if exists "catalog_metrics_select_own" on public.catalog_metrics;
drop policy if exists "catalog_metrics_insert_own" on public.catalog_metrics;
drop policy if exists "catalog_metrics_update_own" on public.catalog_metrics;
drop policy if exists "catalog_metrics_delete_own" on public.catalog_metrics;

drop policy if exists "ai_insights_select_own_or_owned_metric" on public.ai_insights;
drop policy if exists "ai_insights_insert_own_or_owned_metric" on public.ai_insights;
drop policy if exists "ai_insights_update_own_or_owned_metric" on public.ai_insights;
drop policy if exists "ai_insights_delete_own_or_owned_metric" on public.ai_insights;

drop policy if exists "asset_actions_select_accessible_track" on public.asset_actions;
drop policy if exists "asset_actions_insert_accessible_track" on public.asset_actions;
drop policy if exists "asset_actions_update_accessible_track" on public.asset_actions;
drop policy if exists "asset_actions_delete_accessible_track" on public.asset_actions;

-- 4) Profiles: user can only access their own row.
create policy "profiles_select_own"
  on public.profiles
  for select
  using (id = auth.uid()::text);

create policy "profiles_insert_own"
  on public.profiles
  for insert
  with check (id = auth.uid()::text);

create policy "profiles_update_own"
  on public.profiles
  for update
  using (id = auth.uid()::text)
  with check (id = auth.uid()::text);

create policy "profiles_delete_own"
  on public.profiles
  for delete
  using (id = auth.uid()::text);

-- 5) Artist membership rows are self-scoped.
create policy "artist_members_select_own_memberships"
  on public.artist_members
  for select
  using (user_id = auth.uid()::text);

create policy "artist_members_insert_self"
  on public.artist_members
  for insert
  with check (user_id = auth.uid()::text);

create policy "artist_members_update_self"
  on public.artist_members
  for update
  using (user_id = auth.uid()::text)
  with check (user_id = auth.uid()::text);

create policy "artist_members_delete_self"
  on public.artist_members
  for delete
  using (user_id = auth.uid()::text);

-- 6) Artists visible/editable only to members of that artist.
create policy "artists_select_member"
  on public.artists
  for select
  using (public.is_artist_member(id));

create policy "artists_insert_member"
  on public.artists
  for insert
  with check (public.is_artist_member(id));

create policy "artists_update_member"
  on public.artists
  for update
  using (public.is_artist_member(id))
  with check (public.is_artist_member(id));

create policy "artists_delete_member"
  on public.artists
  for delete
  using (public.is_artist_member(id));

-- 7) Tracks: owner by user_id or delegated artist membership by artist_id.
create policy "tracks_select_owner_or_member"
  on public.tracks
  for select
  using (
    user_id = auth.uid()::text
    or (artist_id is not null and public.is_artist_member(artist_id))
  );

create policy "tracks_insert_owner_or_member"
  on public.tracks
  for insert
  with check (
    user_id = auth.uid()::text
    or (artist_id is not null and public.is_artist_member(artist_id))
  );

create policy "tracks_update_owner_or_member"
  on public.tracks
  for update
  using (
    user_id = auth.uid()::text
    or (artist_id is not null and public.is_artist_member(artist_id))
  )
  with check (
    user_id = auth.uid()::text
    or (artist_id is not null and public.is_artist_member(artist_id))
  );

create policy "tracks_delete_owner_or_member"
  on public.tracks
  for delete
  using (
    user_id = auth.uid()::text
    or (artist_id is not null and public.is_artist_member(artist_id))
  );

-- 8) Imports: owner by user_id only.
create policy "imports_select_own"
  on public.imports
  for select
  using (user_id = auth.uid()::text);

create policy "imports_insert_own"
  on public.imports
  for insert
  with check (user_id = auth.uid()::text);

create policy "imports_update_own"
  on public.imports
  for update
  using (user_id = auth.uid()::text)
  with check (user_id = auth.uid()::text);

create policy "imports_delete_own"
  on public.imports
  for delete
  using (user_id = auth.uid()::text);

-- 9) Catalog metrics: owner by user_id only.
create policy "catalog_metrics_select_own"
  on public.catalog_metrics
  for select
  using (user_id = auth.uid()::text);

create policy "catalog_metrics_insert_own"
  on public.catalog_metrics
  for insert
  with check (user_id = auth.uid()::text);

create policy "catalog_metrics_update_own"
  on public.catalog_metrics
  for update
  using (user_id = auth.uid()::text)
  with check (user_id = auth.uid()::text);

create policy "catalog_metrics_delete_own"
  on public.catalog_metrics
  for delete
  using (user_id = auth.uid()::text);

-- 10) AI insights: direct owner by user_id OR linked owned metric.
create policy "ai_insights_select_own_or_owned_metric"
  on public.ai_insights
  for select
  using (
    user_id = auth.uid()::text
    or (
      metrics_id is not null
      and exists (
        select 1
        from public.catalog_metrics cm
        where cm.id = ai_insights.metrics_id
          and cm.user_id = auth.uid()::text
      )
    )
  );

create policy "ai_insights_insert_own_or_owned_metric"
  on public.ai_insights
  for insert
  with check (
    user_id = auth.uid()::text
    or (
      metrics_id is not null
      and exists (
        select 1
        from public.catalog_metrics cm
        where cm.id = ai_insights.metrics_id
          and cm.user_id = auth.uid()::text
      )
    )
  );

create policy "ai_insights_update_own_or_owned_metric"
  on public.ai_insights
  for update
  using (
    user_id = auth.uid()::text
    or (
      metrics_id is not null
      and exists (
        select 1
        from public.catalog_metrics cm
        where cm.id = ai_insights.metrics_id
          and cm.user_id = auth.uid()::text
      )
    )
  )
  with check (
    user_id = auth.uid()::text
    or (
      metrics_id is not null
      and exists (
        select 1
        from public.catalog_metrics cm
        where cm.id = ai_insights.metrics_id
          and cm.user_id = auth.uid()::text
      )
    )
  );

create policy "ai_insights_delete_own_or_owned_metric"
  on public.ai_insights
  for delete
  using (
    user_id = auth.uid()::text
    or (
      metrics_id is not null
      and exists (
        select 1
        from public.catalog_metrics cm
        where cm.id = ai_insights.metrics_id
          and cm.user_id = auth.uid()::text
      )
    )
  );

-- 11) Asset actions: enforce access via parent track ownership/membership.
create policy "asset_actions_select_accessible_track"
  on public.asset_actions
  for select
  using (
    exists (
      select 1
      from public.tracks t
      where t.id = asset_actions.track_id
        and (
          t.user_id = auth.uid()::text
          or (t.artist_id is not null and public.is_artist_member(t.artist_id))
        )
    )
  );

create policy "asset_actions_insert_accessible_track"
  on public.asset_actions
  for insert
  with check (
    exists (
      select 1
      from public.tracks t
      where t.id = asset_actions.track_id
        and (
          t.user_id = auth.uid()::text
          or (t.artist_id is not null and public.is_artist_member(t.artist_id))
        )
    )
  );

create policy "asset_actions_update_accessible_track"
  on public.asset_actions
  for update
  using (
    exists (
      select 1
      from public.tracks t
      where t.id = asset_actions.track_id
        and (
          t.user_id = auth.uid()::text
          or (t.artist_id is not null and public.is_artist_member(t.artist_id))
        )
    )
  )
  with check (
    exists (
      select 1
      from public.tracks t
      where t.id = asset_actions.track_id
        and (
          t.user_id = auth.uid()::text
          or (t.artist_id is not null and public.is_artist_member(t.artist_id))
        )
    )
  );

create policy "asset_actions_delete_accessible_track"
  on public.asset_actions
  for delete
  using (
    exists (
      select 1
      from public.tracks t
      where t.id = asset_actions.track_id
        and (
          t.user_id = auth.uid()::text
          or (t.artist_id is not null and public.is_artist_member(t.artist_id))
        )
    )
  );

commit;
