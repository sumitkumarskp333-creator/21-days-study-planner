# 21 DAYS — Study Transformation

A responsive React + Vite study planner that works as a website and installable Android PWA.

## Run locally

1. Install Node.js 20+.
2. In this folder run `npm install`.
3. Run `npm run dev` and open the local URL shown by Vite.
4. Create a production build with `npm run build`.

## Deploy

Deploy the project to any static hosting provider that supports Vite (for example Netlify, Vercel, Cloudflare Pages, or GitHub Pages with the correct base path). The production output is `dist/`.

## Android install

Deploy the site over HTTPS, open it in Chrome on Android, then use the browser menu → **Install app** or **Add to Home screen**. The manifest and service worker are included.

## Local storage and offline

Daily plans are saved automatically in the current browser's local storage. The service worker caches the app shell. Export a JSON backup regularly. Offline changes remain on that device.

## Optional cloud accounts and cross-device sync

Cloud sync requires a Supabase project:

1. Create a Supabase project.
2. Run `supabase-schema.sql` in the Supabase SQL Editor.
3. Copy `.env.example` to `.env` and set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.
4. Restart the dev server or rebuild/redeploy.
5. Use the account button in the app to sign up or sign in.

The Supabase table uses row-level security so users can access only their own study plan. The first version uses a simple last-saved cloud payload; local-only mode works without Supabase.

## Notes

- Reminder setting requests notification permission; browser notifications require a separately implemented scheduler/push service for reliable background reminders. This starter stores the reminder preference but does not run a background alarm.
- Offline edits are saved locally. For robust multi-device conflict resolution, add a queued sync/outbox and version-based merge before production use.
