-- شغّله بعد إنشاء حسابك في Authentication → Users.
insert into public.members (user_id, role)
select id,'admin' from auth.users where email='a.osama2007771@gmail.com'
on conflict (user_id) do update set role=excluded.role;
delete from public.members where role <> 'admin';
