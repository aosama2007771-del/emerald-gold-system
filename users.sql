-- شغّله بعد إنشاء admin@zomorod.app في Authentication → Users.
insert into public.members (user_id, role)
select id,'admin' from auth.users where email='admin@zomorod.app'
on conflict (user_id) do update set role=excluded.role;
delete from public.members where role <> 'admin';
