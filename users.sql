-- شغّله بعد إنشاء المستخدمين
insert into public.members (user_id, role)
select id,'admin' from auth.users where email='admin@zomorod.app'
on conflict (user_id) do update set role=excluded.role;
insert into public.members (user_id, role)
select id,'viewer' from auth.users where email='owner@zomorod.app'
on conflict (user_id) do update set role=excluded.role;
