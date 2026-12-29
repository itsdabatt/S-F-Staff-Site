# Smithers & Friends Staff & Volunteer Hub

This repository contains a mobile-friendly website for **Smithers & Friends Community Group, Inc.** with an easy volunteer signup and a password-protected staff workspace.

## Features
- Public list of upcoming events and volunteer roles, full station instructions, and no-login volunteer registration
- Staff login through Supabase Auth (not a fake browser password)
- Create events and volunteer roles; publish/unpublish events
- See private volunteer signups
- Log preparation notes, station reports, volunteer/attendance counts, supply use, expenses, follow-ups, and grant outcomes
- Export event records as CSV
- Responsive layout that works on phones and computers

## First-time setup (about 15–30 minutes)
1. Create a free project at https://supabase.com and save the database password somewhere safe. Do **not** commit it to GitHub.
2. In the Supabase **SQL Editor**, paste the entire contents of `supabase.sql` and run it.
3. Find the **Project URL** and **publishable/anon key** in the Supabase project settings. Edit `config.js` in this repository with those two public values. **Never paste a service_role, secret key, or database password into GitHub.**
4. In Supabase **Authentication > Users**, invite/create a user for yourself and one for Katherine, with separate emails and passwords. Turn off public signup in authentication settings so strangers cannot register as staff.
5. Copy each user's UUID. In the **SQL Editor**, execute an `insert into public.staff_members ...` statement using each person's UUID and display name. Two examples:
   ```sql
   insert into public.staff_members (user_id, display_name, role)
   values ('YOUR-AUTH-USER-UUID','Your Name','admin');
   insert into public.staff_members (user_id, display_name, role)
   values ('KATHERINE-AUTH-USER-UUID','Katherine McGraw','admin');
   ```
   Only authorized people added to staff_members may see private records.
6. In GitHub open **Settings > Pages**. Under **Build and deployment**, choose **Deploy from a branch**, then **main**, **/(root)**, and save.
7. The Pages address should be: **https://itsdabatt.github.io/S-F-Staff-Site/**. GitHub Pages may take a little while to publish. Open it, sign in, add an event and roles, then click **Publish event**.
8. Test a signup and check that it appears in the staff dashboard.

## How to change the site
On GitHub, open a file and click the pencil icon to edit it, then commit. `index.html` holds the design and site behavior, `config.js` holds the public database connection, and `supabase.sql` is the initial database setup.

## Important privacy and limitations
- This GitHub repo is **public**. Never upload volunteer spreadsheets, signed forms, passwords, private notes, or identifiable family information to this repo.
- Volunteer names, emails and phones are stored in Supabase and readable only by approved staff through RLS.
- There is **no staff self-registration**. Use Supabase Auth and add approved account UUIDs to the staff_members table.
- Volunteer capacity is validated by the database trigger, which prevents overbooking. Public UI displays the total role capacity rather than live remaining vacancies.
- This is a working starter version, not yet a full production document archive. Signed forms, file uploads, role editing, volunteer check-in/out, and printable grant reports should be added later with protected storage and access controls.
- Consider a CAPTCHA, rate limits, and a volunteer privacy notice before widely sharing the signup form; open public forms can attract spam.
- Back up records from Supabase periodically. CSV exports are available for event logs.

Questions about the organization: https://smithersandfriends.org


## Family texting center (new module)

A staff-only Wiggle Days Family Texting Center was added at `/family-texting/`. It includes family contacts, recorded SMS permission, select-all/uncheck announcement tools, private reply threads and message history. The sender and webhook code are stored in `supabase/functions/` for later activation with a separate approved S&F texting number. **Live SMS is not active yet.** The main `config.js` still needs a real Supabase project, the `family-texting/database.sql` migration must be run, and the SMS gateway must be registered and tested. See [the module setup guide](family-texting/README.md). Never commit real parent contact information or provider credentials to the public repository.

## Google staff sign-in and WD8 handover (December 29, 2026)

**Status:** Google sign-in code is committed; it is not active until the Supabase and Google OAuth settings are connected. The existing live Sites Command Center remains the active WD8 portal. This public repository contains only public event planning information and code, not private records, credentials or admin documents.

1. Connect an organization-controlled Supabase project. Run `supabase.sql` once in its SQL editor. Run `wd8-seed.sql` after it to add the January 9 event and 15 preferred jobs as an unpublished draft.
2. In Google Cloud Console create a Web OAuth client and configure the consent screen. Follow [Supabase Google sign-in setup](https://supabase.com/docs/guides/auth/social-sign-in/auth-google), using the callback URL shown in Supabase Authentication > Providers > Google. Enter the client ID and client secret in Supabase only, never in GitHub. Enable the Google provider.
3. In Supabase Authentication > URL Configuration, set the site URL and allowed redirect URL to `https://itsdabatt.github.io/S-F-Staff-Site/`. Allow new Google users to authenticate if required; authentication alone does **not** grant staff access. Keep the staff membership table protected by RLS. Do not grant staff based on unverified email strings.
4. Colin and Katherine each sign in with their own chosen Google accounts. Their first attempt will show not approved until the account's UUID is added to `public.staff_members` by the database administrator. In Supabase Authentication > Users verify the account identity, then add the corresponding UUID and `admin` role as above. Add other approved staff with `staff` role. Remove the staff_members row to revoke access. The app checks membership and RLS on private operations; password sign-in remains an alternative for existing approved accounts.
5. Configure only the project URL and public publishable/anon key in `config.js`. Enable GitHub Pages from main root if needed. Confirm on the actual hosted URL that Google login succeeds for an approved admin, unapproved accounts are denied, anonymous visitors cannot view private records, and a staff member sees only authorized data. Current schema gives all approved staff shared event management and reporting access; finer admin-only data permissions are not implemented yet.
6. Before switching the staff team, export any live event signups, hours and reports from the existing Command Center, import/verify them securely in the new database, reconcile duplicates, and confirm signup cutover. Only then publish the draft WD8 event in the new portal. No live records have been transferred by the seed. The current Sites portal has the full document library, check-in/out, and trackers; the GitHub version is not yet feature-equivalent. Do not share the internal master PDF or family records in this public repository.

Current WD8 volunteer portal: https://sf-event-command-center.kocgames.chatgpt.site/volunteer?event=wd8-2027-01-09
