-- شغّله بعد إنشاء المستخدمين
insert into public.members (user_id, role)
select id,'admin' from auth.users where email=a.osama2007771@gmail.com.app'
  password=Ahmed_2030@
on conflict (user_id) do update set role=excluded.role;
insert into public.members (user_id, role)
select id,'viewer' from auth.users where email='owner@zomorod.app'
on conflict (user_id) do update set role=excluded.role;
