# TaskPlanner

A personal planning workspace for the things you want to do, build, and become.

## Current MVP
- Overview dashboard with today's focus, upcoming tasks, and goal snapshots
- Built-in calendar with day, week, month, and year views
- Tasks with due dates, optional times, categories, priorities, and completion status
- Goals that can be measurable or open-ended
- Projects with subtasks and nested subprojects
- Private per-account cloud storage and cross-device updates through Supabase
- Browser-local cache for faster loading

## Configure Supabase
1. Create a Supabase project.
2. Run `supabase/schema.sql` in the Supabase SQL Editor.
3. In the project root, create a file named `.env.local`:
   ```
   VITE_SUPABASE_URL=https://YOUR_PROJECT_ID.supabase.co
   VITE_SUPABASE_ANON_KEY=YOUR_SUPABASE_PUBLISHABLE_KEY
   ```
4. Use the same email/password account on each device. Sign-up may require email confirmation depending on your Supabase Auth settings.

The publishable key is designed for client-side use. Row Level Security in the SQL schema restricts each account to its own planner data. Never put a Supabase service-role key in this app.

## Run locally
```bash
npm install
npm run dev
``

To open the development server from another device on the same Wi-Fi:
```bash
npm run dev -- --host 0.0.0.0
``

## Build
```bash
npm run build
``

The development server must remain running for the local app URL to work. Hosting the frontend is a separate step if you want to use TaskPlanner without your computer running the dev server.
