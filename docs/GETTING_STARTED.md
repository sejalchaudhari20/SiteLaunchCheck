# Getting Started

This guide covers installing and running SiteLaunchCheck locally.

## Requirements

- Node.js 20.9 or newer
- npm (included with Node.js)
- An internet connection for installing packages and crawling websites

No external API keys are required for the local app.

## Install and start

1. Extract the project ZIP.
2. Open a terminal in the extracted `SiteLaunchCheck` project folder.
3. Install the exact dependencies from the lock file and set up Prisma:

   ```bash
   npm ci
   npx prisma generate
   npx prisma db push
   ```

4. Start the development server:

   ```bash
   npm run dev
   ```

5. Open [http://localhost:3000](http://localhost:3000).

The database is SQLite, configured in `prisma/schema.prisma`. The setup command creates `prisma/dev.db` on your machine; this local database is intentionally not included in the ZIP. No `.env` file is needed for the default local setup.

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

## Data and deployment notes

- Audit reports and feedback are stored in the local SQLite database at `prisma/dev.db`.
- The analytics event repository is in memory, so those events are cleared when the server restarts.
- A deployment must provide persistent storage for SQLite or be updated to use a production database. Many serverless filesystems are temporary and are not suitable for storing this SQLite file.
- The admin analytics page currently accepts the hard-coded demo password `admin`. This is not secure authentication. Do not expose the app or admin pages publicly until you replace it with server-side authentication and review all admin API routes.
- Treat URLs and feedback saved by the app as potentially sensitive user data. Set up appropriate privacy disclosures, retention, backups, and access controls before using it with real users.

## Troubleshooting

- **Prisma cannot find its client:** Run `npx prisma generate` again after `npm ci`.
- **Database/table errors:** Run `npx prisma db push` from the project root.
- **Port 3000 is already in use:** Stop the other process or run `npm run dev -- --port 3001`, then open `http://localhost:3001`.
- **Audit fails for a particular site:** Confirm its URL is correct and publicly accessible; the target site may block automated crawlers.
