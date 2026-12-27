create table if not exists public.zg (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  data jsonb not null,
  created_at timestamptz not null default now()
);

create index if not exists zg_user_id_idx on public.zg (user_id);

alter table public.zg enable row level security;
grant select, insert, update, delete on public.zg to authenticated;

drop policy if exists "Users can manage their own gold records" on public.zg;
create policy "Users can manage their own gold records"
  on public.zg
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'zg'
  ) then
    alter publication supabase_realtime add table public.zg;
  end if;
end
$$;
