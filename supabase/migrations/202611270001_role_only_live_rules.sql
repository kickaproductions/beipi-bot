alter table public.discord_live_settings
  alter column alert_channel_id drop not null,
  alter column alert_channel_name drop not null,
  add constraint discord_live_settings_channel_or_role_check
  check (
    alert_channel_id is not null
    or (creator_role_id is not null and live_role_id is not null)
  );
