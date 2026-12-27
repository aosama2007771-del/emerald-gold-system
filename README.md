# الزمرد الأخاذ

موقع إدارة مخزون الذهب، مستضاف على GitHub Pages، مع تسجيل دخول وتخزين بيانات عبر Supabase.

## إعداد Supabase

1. من **SQL Editor** شغّل أحدث محتوى `schema.sql` من المستودع. يتضمن منح صلاحيات الجدول لدور المستخدم المسجّل مع تفعيل RLS.
2. من **Authentication → Users** أنشئ مستخدم الدخول بالبريد الإلكتروني الذي اخترته، وحدد كلمة مرور قوية. لا تضع البريد أو كلمة المرور في ملفات الموقع.
3. من **Authentication → URL Configuration** اضبط Site URL على رابط GitHub Pages، وأضف الرابط نفسه إلى Redirect URLs بعد النشر.
4. من **Project Settings → API Keys** استخدم Publishable key في `index.html`. هذا المفتاح مخصص للمتصفح؛ لا تضع Secret أو `service_role` key في الموقع.

سياسة RLS في `schema.sql` تعزل سجلات كل مستخدم عن الآخرين. لا تسمح بتجاوز RLS من سياسات إضافية.

## النشر على GitHub Pages

فعّل Pages من إعدادات المستودع واختر الفرع `main` والمجلد `/ (root)`. رابط الموقع سيكون:

`https://aosama2007771-del.github.io/emerald-gold-system/`
