create table if not exists public.records(id text primary key, data jsonb not null);
create table if not exists public.members(
  user_id uuid primary key references auth.users on delete cascade,
  role text not null default 'admin'
);

alter table public.records enable row level security;
alter table public.members enable row level security;
grant usage on schema public to authenticated;
grant select on public.members to authenticated;
grant select, insert, update, delete on public.records to authenticated;

alter table public.members drop constraint if exists members_role_check;
delete from public.members where role <> 'admin';
alter table public.members alter column role set default 'admin';
alter table public.members add constraint members_role_check check (role = 'admin');

drop policy if exists me on public.members;
drop policy if exists rd on public.records;
drop policy if exists wr on public.records;
create policy me on public.members for select to authenticated using (user_id = auth.uid() and role = 'admin');
create policy rd on public.records for select to authenticated using (exists(select 1 from public.members where user_id = auth.uid() and role='admin'));
create policy wr on public.records for all to authenticated using (exists(select 1 from public.members where user_id = auth.uid() and role='admin')) with check (exists(select 1 from public.members where user_id = auth.uid() and role='admin'));
do $$ begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname='supabase_realtime' and schemaname='public' and tablename='records'
  ) then
    alter publication supabase_realtime add table public.records;
  end if;
end $$;
