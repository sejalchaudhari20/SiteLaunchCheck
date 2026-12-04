# Getting Started

This guide covers running SiteLaunchCheck locally and deploying it to Vercel.

## Requirements

- Node.js 22.17 or newer (or Node.js 24+)
- npm (included with Node.js)
- An internet connection for installing packages and crawling websites
- A PostgreSQL database (Neon is recommended for Vercel)

## Create a database

1. Create a project in Neon.
2. Create separate branches for development and production so local testing cannot change production data.
3. In Neon, open **Connect** for each branch. Copy the pooled connection string for `DATABASE_URL` and the direct (non-pooled) connection string for `DATABASE_URL_UNPOOLED`.

Copy `.env.example` to `.env` in the project root. Put the development branch's connection strings in `.env`, or sign in with the Neon CLI and run `neon env pull --branch production --file .env` to pull the production branch. Do not commit `.env` or share its contents.

## Install and start

1. Extract the project ZIP.
2. Open a terminal in the extracted `SiteLaunchCheck` project folder.
3. Configure `.env` as described above, then install dependencies and apply the database migration:

   ```bash
   npm ci
   npm run db:migrate
   ```

4. Start the development server:

   ```bash
   npm run dev
   ```

5. Open [http://localhost:3000](http://localhost:3000).

To stop the development server, press `Ctrl+C` in the terminal.

## Run a website audit

1. Open the home page and enter the full URL of a publicly reachable website.
2. Start the audit and wait for the results.
3. Review the score and findings, then open or download the report if needed.

The app must be able to reach the website being audited. Some sites block automated requests, require login, or restrict access; those sites may not return a complete audit.

## Useful commands

```bash
npm run dev       # Start the development server
npm run lint      # Run ESLint
npx vitest run    # Run the test suite
npm run build     # Create a production build
npm run start     # Serve the production build (run build first)
```

For production mode locally:

```bash
npm run build
npm run start
```

Then open [http://localhost:3000](http://localhost:3000).

## Deploy to Vercel

1. Import the Git repository into Vercel.
2. In **Project Settings → Environment Variables**, add:
   - `DATABASE_URL`: the Neon pooled connection string.
   - `DATABASE_URL_UNPOOLED`: the Neon direct (non-pooled) connection string used by Prisma migrations.
   Add both for Production and Preview. Use the production database for Production and a separate development database for Preview.
3. In **Project Settings → General → Node.js Version**, select Node.js 22.x or newer. The project requires Node.js 22.17+ or 24+.
4. In **Project Settings → Build and Development Settings**, set **Build Command** to `npm run vercel-build`.
5. Redeploy. The build command generates Prisma Client, applies pending migrations, and builds the app.

Audit reports and feedback are stored in PostgreSQL. The existing local `prisma/dev.db` is not deleted or migrated; reports already in that file will not appear in the new database.

## Data and deployment notes

- The analytics event repository is in memory, so those events are cleared when the server restarts.
- The admin analytics page currently accepts the hard-coded demo password `admin`. This is not secure authentication. Do not expose the app or admin pages publicly until you replace it with server-side authentication and review all admin API routes.
- Treat URLs and feedback saved by the app as potentially sensitive user data. Set up appropriate privacy disclosures, retention, backups, and access controls before using it with real users.

## Troubleshooting

- **Prisma cannot find its client:** Run `npm run db:generate`.
- **Database/table errors:** Check that both `DATABASE_URL` and `DATABASE_URL_UNPOOLED` are set for the correct environment, then run `npm run db:migrate` locally or redeploy to apply production migrations.
- **Port 3000 is already in use:** Stop the other process or run `npm run dev -- --port 3001`, then open `http://localhost:3001`.
- **Audit fails for a particular site:** Confirm its URL is correct and publicly accessible; the target site may block automated crawlers.
