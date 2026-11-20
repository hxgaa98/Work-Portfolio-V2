-- =========================================================
-- Portfolio database for Supabase (free tier)
-- Run once in: Supabase → SQL Editor → New query → Run
-- =========================================================

-- 1. Admins (only these emails can edit)
create table if not exists public.admins (email text primary key);
insert into public.admins (email) values ('hegaarooban@gmail.com') on conflict do nothing;  -- <-- CHANGE THIS
alter table public.admins enable row level security;

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where email = auth.jwt() ->> 'email');
$$;

-- 2. Profile (single row, id = 1)
create table if not exists public.profile (
  id int primary key default 1 check (id = 1),
  name text, whatsapp text, "whatsappMessage" text, logo text,
  initial text, color text, role text, avatar text,
  updated_at timestamptz default now()
);

-- 3. Projects
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  sort_order int not null default 0,
  title text not null,
  year int,
  type text[] default '{}',
  category text[] default '{}',
  role text, tools text, "desc" text,
  top10 boolean default false,
  top10_rank int,
  featured boolean default false,
  video text, badge text, gradient text,
  thumb text, poster text, banner text,
  updated_at timestamptz default now()
);

-- 4. Security: everyone can READ, only admins can WRITE
alter table public.profile  enable row level security;
alter table public.projects enable row level security;

drop policy if exists "public read profile"  on public.profile;
drop policy if exists "admin write profile"  on public.profile;
drop policy if exists "public read projects" on public.projects;
drop policy if exists "admin write projects" on public.projects;
create policy "public read profile"  on public.profile  for select using (true);
create policy "admin write profile"  on public.profile  for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "public read projects" on public.projects for select using (true);
create policy "admin write projects" on public.projects for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- 5. Image storage bucket (public URLs, admin-only uploads)
insert into storage.buckets (id, name, public) values ('portfolio', 'portfolio', true)
on conflict (id) do update set public = true;

drop policy if exists "public read portfolio images" on storage.objects;
drop policy if exists "admin upload portfolio images" on storage.objects;
drop policy if exists "admin update portfolio images" on storage.objects;
drop policy if exists "admin delete portfolio images" on storage.objects;
create policy "public read portfolio images"  on storage.objects for select using (bucket_id = 'portfolio');
create policy "admin upload portfolio images" on storage.objects for insert to authenticated with check (bucket_id = 'portfolio' and public.is_admin());
create policy "admin update portfolio images" on storage.objects for update to authenticated using (bucket_id = 'portfolio' and public.is_admin());
create policy "admin delete portfolio images" on storage.objects for delete to authenticated using (bucket_id = 'portfolio' and public.is_admin());

-- 6. Seed with your current projects.json
insert into public.profile (id, name, whatsapp, "whatsappMessage", logo, initial, color, role, avatar)
values (1, 'Hegaarooban Phoobalan', '60126112900', 'Hi Hegaa, I saw your portfolio and I''d like to talk.', 'AXE', 'H', '#e50914', 'VFX Artist & Filmmaker', null)
on conflict (id) do nothing;

insert into public.projects (sort_order, title, year, type, category, role, tools, "desc", top10, top10_rank, featured, video, badge, gradient, thumb, poster, banner)
select * from (values
  (0,'Manna Vaara - Music Video',2025,array['3D & VFX','Music Video']::text[],array['Music Video']::text[],'3D Artist','Blender','Work on the entire 3D universe of the Music Video.',true,1,true,'https://youtu.be/AjVpd4xWsB8?si=HPWris_nBGgz-uyr',null,'linear-gradient(135deg,#314755,#26a0da)','img/mannavaara-thumb.png','img/mannavaara-poster.png','img/Mannavaara-banner.jpg'),
  (1,'Bayaran: Prologue',2026,array['Film']::text[],array['Short Film']::text[],'Director','Premier Pro, After Effects, Blender','Jangan jawab doa itu. Jangan sentuh syiling itu. Jangan buka pintu itu.',true,2,true,'https://www.youtube.com/watch?v=h4uiGzd8vHc',null,'linear-gradient(135deg,#0f2027,#2c5364)','img/Bayaran-Youtube-Thumbnail.png','img/Bayaran-Poster-Insta.jpg','img/Bayaran-Youtube-Thumbnail.png'),
  (2,'Basha Killadi',2026,array['Music Video','3D & VFX']::text[],array['Short Film']::text[],'Director / Editor','DaVinci Resolve, Premier Pro, After Effects','Basha Killadi is a music video that blends Hip Hop and Street culture. The video showcases vibrant visuals and dynamic editing to create an immersive experience.',true,null,true,null,null,'linear-gradient(135deg,#42275a,#734b6d)','img/yt-thumbnail.jpg','img/Basha-Killadi-Print-Poster.jpg','img/yt-thumbnail.jpg'),
  (3,'Kural',2026,array['Film']::text[],array['Short Film']::text[],'Director / Editor','DaVinci Resolve Studio, Premier Pro, After Effects, Photoshop','When a frantic phone call forces Arjun to transfer his savings to rescue a loved one, he discovers the caller was a flawless AI deepfake. But the terrifying truth soon emerges: the cybercriminal didn''t just want his money—he wanted to record the sound of his fear.',false,null,true,'https://www.youtube.com/watch?v=boqwjKsFdN0&t=291s',null,'linear-gradient(135deg,#870000,#190a05)','img/Kural-Thumb.png','img/Kural-Poster.png','img/Kural-Banner.png'),
  (4,'Karma',2026,array['Film']::text[],array['Short Film','3D & VFX']::text[],'Director / Editor','DaVinci Resolve Studio, After Effects, Premiere Pro, Higgesfield','Brand spot with a full CG product reveal.',true,null,true,null,null,'linear-gradient(135deg,#f12711,#f5af19)',null,null,null),
  (5,'Nam Thirai',2026,array['Event']::text[],array['Short Film Premiere']::text[],'Founder / Organiser',null,'Founder of Nam Thirai, a short film festival in Malaysia that showcases independent films and provides a platform for emerging filmmakers to showcase their work.',false,null,true,'https://www.youtube.com/channel/UCvWxQl4-FGub0KojLtLZRfg',null,'linear-gradient(135deg,#134e5e,#71b280)','img/NAM THIRAI Thumbnail.png','img/NAM THIRAI Film Festival Poster.png','img/NAM THIRAI Thumbnail.png'),
  (6,'Queen of Hearts',2026,array['Film']::text[],array['Short Film']::text[],'Director / Editor','RED, Resolve','Documentary shot over three seasons.',true,null,false,null,null,'linear-gradient(135deg,#232526,#414345)',null,null,null),
  (7,'Ummah - Music Video',2026,array['3D & VFX','Music Video']::text[],array['Music Video']::text[],'3D Artist','Blender','3D animated end-credit for the music video.',false,null,true,'https://youtu.be/7dFL5pVFUhs?si=HzhuOR5A82eRvLI4&t=314',null,'linear-gradient(135deg,#4568dc,#b06ab3)','img/Ummah-Thumb.png','img/Ummah-poster.png','img/Ummah-Banner.png'),
  (8,'NiNA - Music Video',2026,array['3D & VFX','Music Video']::text[],array['Music Video']::text[],'3D Artist','Blender, After Effects','Creating an entirely new 3D Environment from scratch to show a Western Town.',true,null,true,'https://youtu.be/4Z5VFMmpkPg?si=wHE_t2AeWh_mcSrU&t=11',null,'linear-gradient(135deg,#0b486b,#f56217)','img/Nina-thumb.png','img/Nina-poster.png','img/Nina-banner.png'),
  (9,'Kathirvelan - Music Video',2026,array['Music Video']::text[],'{}'::text[],'Director of Photography','Sony A7iV, DJI RS4 Gimbal','A Devotional Music Video for our Murugan.',true,null,true,'https://www.youtube.com/watch?v=-rKGR6UMZMs&list=RD-rKGR6UMZMs&start_radio=1',null,'linear-gradient(135deg,#1d4350,#a43931)','img/Kathir-thumb.png','img/Kathir-poster.png','img/Kathir-banner.png'),
  (10,'Breakdown Reel',2024,array['3D & VFX']::text[],array['Reel']::text[],'Artist','Various','A shot-by-shot breakdown of recent work.',false,null,false,null,null,'linear-gradient(135deg,#355c7d,#c06c84)',null,null,null),
  (11,'Behind the Scenes',2023,array['Film']::text[],array['BTS']::text[],'Editor','Premiere','Making-of footage from set.',false,null,false,null,null,'linear-gradient(135deg,#3a1c71,#d76d77)',null,null,null),
  (12,'Early Work',2019,array['Event']::text[],array['Student']::text[],'Artist','After Effects','Where it started.',false,null,false,null,null,'linear-gradient(135deg,#373b44,#4286f4)',null,null,null)
) v
where not exists (select 1 from public.projects);