# South African Income Tax Tracker

A small, installable web app for recording monthly US-dollar income, rand conversion rates, Capitec incoming payment and account fees, deductible business expenses, and provisional tax estimates.

## Supabase sync setup

1. Create or choose a Supabase project.
2. Open the SQL Editor and run [`supabase-setup.sql`](./supabase-setup.sql).
3. In the app's **Sync across devices** panel, enter the project URL and publishable key.
4. Create a sync account and confirm the email if Supabase email confirmation is enabled.
5. Sign in with the same account on each device. Existing local entries are merged by month; the local copy wins when both devices have an entry for the same month.

Use only the project URL and publishable (anon) key. Do not put a service-role key in the browser. The included table has row-level security enabled and gives each authenticated user access only to their own payload. Supabase credentials are saved in that browser's local storage and must be entered once on each device.

## Install on iPhone

Open the published app in Safari, tap **Share**, then **Add to Home Screen**. Sign in to Supabase to sync between devices. The app shell is cached for offline use; Supabase sync requires a network connection.

## Publishing

The GitHub Actions workflow in `.github/workflows/pages.yml` deploys the repository root to GitHub Pages on every push to `main`. Enable Pages with **GitHub Actions** as the build and deployment source in the repository settings.

## Data and calculations

- Monthly records are saved locally as you type. When Supabase is configured and signed in, changes sync after a short pause.
- CSV export includes the USD amount, monthly rate, gross income, each expense subtotal, total expenses, and Capitec fee estimates. JSON backup includes the local records and draft.
- The expense categories are Rent, Electricity, Internet, and Other. The projected tax estimate deducts annualised business claims, bank fees and other annual deductions from annualised gross income. Avoid entering the same deduction twice.
- The gross-income estimate is USD multiplied by the entered ZAR-per-USD rate. Capitec incoming payment charges default to R100 per international payment, the Main Account fee defaults to R7.50 per month, and any additional/intermediary receiving fee is separately editable. Fee defaults follow Capitec's live fees page; the exchange rate is entered per payment.
- Tax estimates use the built-in SARS individual rates for the selected year, apply the under-65 primary rebate, and annualise gross income and business claims from the average of recorded months. Treat them as planning estimates, not IRP6 submissions.
