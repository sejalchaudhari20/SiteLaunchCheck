# SiteLaunchCheck

SiteLaunchCheck is a website pre-launch QA tool for freelancers, designers, and agencies. It crawls a submitted page and checks SEO, links, images, forms, technical setup, placeholder content, accessibility, and mobile usability.

## Quick start

**Requirements:** Node.js 22.17 or newer (or Node.js 24+) and npm. A PostgreSQL database is also required.

```bash
Copy-Item .env.example .env
# Set DATABASE_URL and DATABASE_URL_UNPOOLED in .env using your Neon connection strings.
npm ci
npm run dev
```

Open [http://localhost:3000](http://localhost:3000). For full setup instructions, usage notes, tests, and known limitations, see [docs/GETTING_STARTED.md](docs/GETTING_STARTED.md).

## Project structure

- `app/` — Next.js App Router pages and API routes
- `components/` — Shared UI and feature components
- `lib/checks/` — Website audit checks by category
- `lib/crawler/` — Page fetching and parsing
- `lib/scoring/` — Audit scoring
- `lib/reports/` — PostgreSQL-backed reports and feedback
- `prisma/` — Database schema
- `tests/` — Vitest tests

## Important before deployment

The admin analytics page currently uses a hard-coded demo password (`admin`) and is not production-secure. Do not expose this project publicly until you replace it with proper server-side authentication and review the application's data handling and hosting setup.
