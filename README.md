# TaskPlanner

A personal planning workspace for the things you want to do, build, and become.

## Current MVP
- Overview dashboard with today's focus, upcoming tasks, and goal snapshots
- Built-in calendar with month, week, and year navigation
- Tasks with due dates, categories, priorities, and completion status
- Goals that can be measurable or open-ended
- Projects with categories, descriptions, and target dates
- Starter life categories
- Browser-local persistence using localStorage

## Run locally
```bash
npm install
npm run dev
```

## Build
```bash
npm run build
```

## Notes
This first version is intentionally local-first: data stays in the browser where the app is used. External Google/Apple calendar synchronization and account-based cloud storage can be added in a later phase.