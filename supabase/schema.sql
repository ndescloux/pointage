create table public.pointage_days (
  user_id uuid not null references auth.users (id) on delete cascade,
  day date not null,
  entry jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.pointage_days enable row level security;

create policy "Users can access their own pointage days"
  on public.pointage_days
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update, delete on public.pointage_days to authenticated;
revoke all on public.pointage_days from anon;

create table public.pointage_settings (
  user_id uuid primary key references auth.users (id) on delete cascade,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.pointage_settings enable row level security;

create policy "Users can access their own pointage settings"
  on public.pointage_settings
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.pointage_settings to authenticated;
revoke all on public.pointage_settings from anon;

do $$
begin
  alter publication supabase_realtime add table public.pointage_days;
  alter publication supabase_realtime add table public.pointage_settings;
exception
  when duplicate_object then null;
end
$$;
