create table records(id text primary key, data jsonb not null);
create table members(user_id uuid primary key references auth.users on delete cascade, role text not null check (role in ('admin','viewer')));
alter table records enable row level security;
alter table members enable row level security;
grant usage on schema public to authenticated;
grant select on public.members, public.records to authenticated;
grant insert, update, delete on public.records to authenticated;
drop policy if exists me on members;
drop policy if exists rd on records;
drop policy if exists wr on records;
create policy me on members for select to authenticated using (user_id = auth.uid());
create policy rd on records for select to authenticated using (exists(select 1 from members where user_id = auth.uid()));
create policy wr on records for all to authenticated using (exists(select 1 from members where user_id = auth.uid() and role='admin')) with check (exists(select 1 from members where user_id = auth.uid() and role='admin'));
do $$ begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname='supabase_realtime' and schemaname='public' and tablename='records'
  ) then
    alter publication supabase_realtime add table public.records;
  end if;
end $$;
