# Portfolio on Supabase + Netlify (free)

GitHub (code) → Netlify (hosting) → Supabase (database, images, admin login)

## 1. Create the database (Supabase)
1. Go to supabase.com → **New project** (Free plan). Save the database password.
2. Open `schema.sql`, change `YOUR-EMAIL@example.com` to your email.
3. Supabase → **SQL Editor → New query** → paste all of `schema.sql` → **Run**.
   This creates the tables, the image bucket, the security rules, and imports your current projects.

## 2. Create your admin login
1. **Authentication → Users → Add user → Create new user**: use the SAME email as above, set a password, tick **Auto Confirm User**.
2. **Authentication → Sign In / Providers → Email**: turn **Allow new users to sign up** OFF.

## 3. Connect the site
1. **Project Settings → API**: copy the **Project URL** and the **anon public** key.
2. Paste them into `config.js`.
   (The anon key is meant to be public; the security rules only let visitors read.)

## 4. Deploy
1. Replace `index.html` and `admin.html` in your GitHub repo, and add `config.js`.
   Keep `img/` and `projects.json` (existing images and a fallback).
2. Netlify redeploys automatically from GitHub.
3. Open `your-site.netlify.app/admin.html` → sign in → edit → **Save & Publish**.

From now on, edits and image uploads go straight to Supabase and are live instantly; no GitHub commits or redeploys.

## Free-tier notes
- Supabase free: 500 MB database, 1 GB file storage. Projects pause after ~1 week with no activity; just click **Restore** in the dashboard (site visits count as activity).
- Netlify free: 100 GB bandwidth/month.
- Keep image sizes as in README (banner 1920×1080, thumb 640×360, poster 600×900); export as JPG/WebP to save space.
