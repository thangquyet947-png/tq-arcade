VIBEPLAY + SUPABASE (GitHub Pages)
=================================

CAC FILE
- index.html: trang kho game cong khai (doc du lieu tu Supabase)
- admin.html: trang dang nhap va quan ly game
- supabase-config.js: noi dien Project URL va Publishable/anon key
- schema.sql: tao bang, RLS, chinh sach quyen va du lieu mau

BUOC 1 - TAO SUPABASE PROJECT
1. Vao https://supabase.com/dashboard va tao project moi.
2. Mo SQL Editor > New query.
3. Dan toan bo noi dung schema.sql vao va bam Run.

BUOC 2 - TAO TAI KHOAN ADMIN DUY NHAT
1. Trong Supabase, vao Authentication > Users.
2. Chon Add user va tao tai khoan email/mat khau cua ban.
3. Xac nhan user da duoc tao. Sao chep UUID cua user.
4. Mo SQL Editor va chay cau lenh sau, thay UUID bang UUID that:

   insert into public.vibeplay_admins (user_id)
   values ('DAN-UUID-TAI-KHOAN-CUA-BAN-VAO-DAY');

5. Trong Authentication > Providers > Email, tat Allow new users to sign up (Disable signups), neu muc nay dang bat.
6. Khong cap quyen Admin cho tai khoan nao khac. Khong tao policy cho client tu them vao vibeplay_admins.

BUOC 3 - CAU HINH WEBSITE
1. Trong Supabase Project Settings > API (hoac Connect), sao chep Project URL va Publishable key (key cu co the hien la anon public).
2. Mo supabase-config.js.
3. Thay YOUR_SUPABASE_PROJECT_URL bang Project URL.
4. Thay YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY bang Publishable key / anon public key.
5. Tuyet doi KHONG dung service_role key hoac secret key trong file nay.

BUOC 4 - DAY LEN GITHUB PAGES
1. Tai len repository ca 4 file: index.html, admin.html, supabase-config.js, schema.sql (schema.sql chi de luu tai lieu, khong can publish nhung co the de trong repo).
2. Ghi de index.html cu bang index.html moi.
3. Commit changes va cho GitHub Pages deploy.
4. Trang cong khai: https://TEN-USERNAME.github.io/TEN-REPOSITORY/
5. Trang Admin: https://TEN-USERNAME.github.io/TEN-REPOSITORY/admin.html

BUOC 5 - AUTH REDIRECT URLS
Trong Supabase Authentication > URL Configuration:
- Site URL: URL GitHub Pages cua ban.
- Redirect URLs: them URL GitHub Pages cua ban va URL admin.html neu Supabase yeu cau.

LUU Y BAO MAT
- Publishable/anon key duoc phep nam trong frontend neu RLS duoc bat va policy dung.
- KHONG bao gio dua service_role/secret key vao HTML, JS, GitHub.
- RLS la lop bao ve thuc su: chi UUID co trong vibeplay_admins duoc insert/update/delete games.
- Quy trinh nay bao ve database; neu nguoi khac co quyen Write/Admin tren GitHub repository thi ho van co the sua website, nen hay giu quyen repository chi cho tai khoan cua ban.
- Hai URL example.github.io trong game mau la du lieu placeholder tu file goc. Hay vao Admin de thay link game that.
- Nen bat 2FA cho tai khoan GitHub va Supabase.
