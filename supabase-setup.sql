-- SAAD ENGINEERING shared company data.
-- Run once in Supabase Dashboard > SQL Editor. RLS keeps each account's row private.
create table if not exists public.saad_company_state (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  revision bigint not null default 1,
  updated_by text,
  updated_at timestamptz not null default now()
);

alter table public.saad_company_state enable row level security;
revoke all on public.saad_company_state from anon, public;
grant select, insert, update, delete on public.saad_company_state to authenticated;

drop policy if exists "Users manage their own SAAD company row" on public.saad_company_state;
create policy "Users manage their own SAAD company row"
  on public.saad_company_state
  for all
  to authenticated
  using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

-- Enable database change events so signed-in devices can receive updates.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'saad_company_state'
  ) then
    execute 'alter publication supabase_realtime add table public.saad_company_state';
  end if;
end $$;
