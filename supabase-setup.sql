begin;

create table if not exists public.studio_journals (
  owner uuid primary key references auth.users(id) on delete cascade,
  revision integer not null default 1 check (revision > 0),
  snapshot jsonb not null check (jsonb_typeof(snapshot) = 'object')
);

alter table public.studio_journals enable row level security;
revoke all on public.studio_journals from public, anon, authenticated;
grant select, insert, update on public.studio_journals to authenticated;

drop policy if exists studio_journal_read on public.studio_journals;
create policy studio_journal_read on public.studio_journals
  for select to authenticated using ((select auth.uid()) = owner);

drop policy if exists studio_journal_insert on public.studio_journals;
create policy studio_journal_insert on public.studio_journals
  for insert to authenticated with check ((select auth.uid()) = owner);

drop policy if exists studio_journal_update on public.studio_journals;
create policy studio_journal_update on public.studio_journals
  for update to authenticated
  using ((select auth.uid()) = owner)
  with check ((select auth.uid()) = owner);

commit;
