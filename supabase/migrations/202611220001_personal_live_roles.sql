alter table public.discord_owner_live_settings
  add column if not exists live_role_id text
  check (live_role_id ~ '^[0-9]{17,20}$');
