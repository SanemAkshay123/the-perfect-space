# The Perfect Space — Deployment & Phone Install Guide

Properties:
- **Villa Heliconia** (Nelamangala, Bangalore) — Check-Out 11:00 AM, Check-In 2:00 PM
- **Irya Nature Stay** (Chikmagalur) — Check-Out 11:00 AM, Check-In 1:00 PM (Daily limit: 100 photos)
- Automatic 15-day data deletion to keep free storage light.

## Step 1: Set Up Free Database (Supabase)
1. Go to https://supabase.com and sign up (Free tier).
2. Click **New Project**, choose a name (e.g., `the-perfect-space`), set a password, choose Mumbai region, and create.
3. Open **SQL Editor** -> **New Query**, paste `supabase-setup.sql`, and click **Run**.
4. Go to **Project Settings** -> **API** and copy your **Project URL** and **anon public** key.

## Step 2: Deploy Free on Vercel
1. Go to https://github.com, create a free repository (e.g., `the-perfect-space`), and upload all files from this unzipped folder.
2. Go to https://vercel.com, sign in with GitHub, click **Add New... -> Project**, select `the-perfect-space`, and click **Deploy**.
3. You will receive a live HTTPS URL (e.g., `https://the-perfect-space.vercel.app`).

## Step 3: Connect Database Inside the App
1. Open your live Vercel URL, switch to **Owner** mode -> **Timings, 15-Day Cleanup & Vercel Setup**.
2. Paste your Supabase **Project URL** and **anon public key**, then click **Save Settings**.

## Step 4: Install ("Download") on Staff & Owner Phones
- **Android (Chrome):** Open your Vercel URL -> tap the 3-dot menu (⋮) -> tap **Install app** or **Add to Home screen**.
- **iPhone (Safari):** Open your Vercel URL -> tap the Share icon -> tap **Add to Home Screen**.
