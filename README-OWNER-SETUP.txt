FURRY & GUY — OWNER-MANAGED WEBSITE

Upload all files in this folder to the ROOT of your GitHub repository (same level as index.html).

MOBILE MENU
The menu button opens an expandable navigation inspired by your reference image. About, Pet Clinic, Pet Store and The Dog Salon have dropdown items.

OWNER-ONLY PHOTO/VIDEO UPLOADS
GitHub Pages is static hosting, so secure owner-only uploads need a backend. This version uses Supabase Auth + Storage.

1. Create a Supabase project at https://supabase.com/
2. In Supabase > Authentication > Users, manually create the owner's email/password account. Do not enable public sign-ups.
3. Copy the owner's User UID from the user details.
4. Open supabase-owner-storage-policies.sql. Replace OWNER_USER_UUID with the owner's UID and run it in Supabase SQL Editor.
5. In Supabase Project Settings > API, copy the Project URL and anon/public key into supabase-config.js. Also enter the owner's UID in ownerUid.
6. Upload/commit all website files to GitHub and wait for GitHub Pages to redeploy.
7. Visit the website, click Owner Login and sign in. Only that owner UID can upload media because Supabase Storage policies enforce access.

Public visitors can view uploaded gallery images/videos but cannot upload or delete them.
Never put a Supabase service_role key in frontend code.

Other features retained: exact supplied logo embedded in header/footer, responsive layout, services, blog, phone and WhatsApp enquiry.
