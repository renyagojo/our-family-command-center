# Our Family — free PWA starter

## What works
Responsive mobile/tablet/desktop interface; eight planner sections; email/password authentication; shared records; add/edit/delete; search; mark complete; PHP formatting; Supabase Row Level Security; installable PWA shell.

This is a functional starter, not yet a specialized calendar grid, recurring reminders, push notifications, medical dose calculator, document vault, automatic grocery aggregation, or full accounting package. Offline caching is for the app shell only; data requires internet.

## 1. Create Supabase
Create a free project at https://supabase.com. In SQL Editor run the first part of `schema.sql` (the final membership insert is commented out). In Authentication > Providers ensure Email is enabled.

Create Mom and Dad accounts in the deployed app (or sign up at the app). Confirm email if prompted. In Authentication > Users copy both UUIDs. Replace MOM_AUTH_USER_UUID and DAD_AUTH_USER_UUID in the commented insert at the bottom of schema.sql, remove the comment markers and run it.

In Project Settings > API copy Project URL and the **publishable** key. Never use a secret or service_role key in browser code.

## 2. Configure
Edit `config.js`: paste the Project URL and publishable key. Keep FAMILY_ID equal to `11111111-1111-4111-8111-111111111111` (or change it in both config.js and the membership insert).

## 3. Publish free
Create a public GitHub repository. Upload the contents of this folder to the repository root. Go to Settings > Pages > Deploy from a branch > main > /(root) > Save. Wait for the published URL, like `https://USERNAME.github.io/REPOSITORY/`.

GitHub Pages sites are publicly reachable, and the source repo must be public for GitHub Free Pages. Keep personal records, passwords, medical documents and secret keys out of the repo. A Supabase publishable key is designed for browser use, but only safe with correct RLS policies.

## 4. Install
Open the published URL in Safari on iPhone/iPad, tap Share > Add to Home Screen. On laptop, bookmark the URL.

## Free-tier caveats
Supabase Free has usage quotas and may pause low-activity projects. Free-tier limits can change. Keep independent backups of important information. The current app has no built-in export/backup feature yet.

Official docs:
- https://supabase.com/pricing
- https://supabase.com/docs/guides/getting-started/the-supabase-way
- https://supabase.com/docs/guides/getting-started/api-keys
- https://docs.github.com/en/pages/quickstart
