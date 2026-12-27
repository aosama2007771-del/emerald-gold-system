create table if not exists public.records (
  id text primary key,
  data jsonb not null
);

alter table public.records enable row level security;
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.records to authenticated;

drop policy if exists rd on public.records;
drop policy if exists wr on public.records;
drop policy if exists records_owner_read on public.records;
drop policy if exists records_owner_insert on public.records;
drop policy if exists records_owner_update on public.records;
drop policy if exists records_owner_delete on public.records;

create policy records_owner_read on public.records
  for select to authenticated
  using ((auth.jwt() ->> 'email') = 'a.osama2007771@gmail.com');

create policy records_owner_insert on public.records
  for insert to authenticated
  with check ((auth.jwt() ->> 'email') = 'a.osama2007771@gmail.com');

create policy records_owner_update on public.records
  for update to authenticated
  using ((auth.jwt() ->> 'email') = 'a.osama2007771@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'a.osama2007771@gmail.com');

create policy records_owner_delete on public.records
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'a.osama2007771@gmail.com');

do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'records'
  ) then
    alter publication supabase_realtime add table public.records;
  end if;
end
$$;
