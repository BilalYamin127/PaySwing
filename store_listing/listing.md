# PaySwing: Play Store listing

Copy each block into Play Console as written. Lengths are checked against
Play limits (see "Checks" at the end).

## App name (max 30)

```text
PaySwing: Safe to Spend
```

Alternative: `SafeSpend Daily`

## Short description (max 80)

```text
Know what is safe to spend, even when income changes.
```

## Full description (max 4000, plain text)

```text
Paid at different times, in different amounts? PaySwing tells you one number each morning: how much is safe to spend today, with your bills and a safety buffer already taken care of.

Made for freelancers, gig workers, drivers, creators, shop owners and anyone whose income goes up and down.

KNOW YOUR NUMBER FOR TODAY
PaySwing takes the money you have, sets aside the bills due before your next income and a buffer for slow months, then spreads the rest over the days until money comes in again. It looks ahead past small payouts too, so a quick weekly payment never hides the rent that is due later. The number never drops below zero, and one tap shows exactly how it was worked out.

STAY AHEAD OF BILLS
Add rent, phone, subscriptions and anything else that repeats, weekly, monthly or yearly. See what is overdue, what is due soon and what is coming up. Mark a bill paid in one tap, and get a reminder on your phone before each one is due.

A BUFFER THAT FITS YOUR INCOME
Your buffer is based on your lowest month in the last three, so it grows and shrinks with real life. Choose how big it is, and watch the buffer meter fill.

BAD MONTH MODE
Tight month? Switch on Bad month mode and PaySwing leaves non-essential bills out of your plan and mutes their reminders. You decide which categories count as essential.

ADD SPENDING IN SECONDS
Type an amount and tap a category. That is it. Your most used categories come first. Log income the same way, from each of your sources.

FORECAST UNEVEN INCOME
Add each income source, how often it pays and when you expect it next. See what is expected in the coming weeks, your income over the last six months, and the range from your lowest to your highest month. Expected income only counts once it arrives.

SEE WHERE IT WENT
Compare this month with last month, in total and by category, and spot how much went on non-essentials.

FEATURES
- Safe to spend today, updated as you spend
- Clear explanation of every number
- Bills and recurring payments with reminders
- Buffer based on your lowest recent month
- Bad month mode for tight months
- Quick add for spending and income
- Income sources with a forecast and history
- Monthly insights by category
- Many currencies, light and dark theme
- Export, import and delete your data at any time

PRIVATE BY DESIGN
No account, no ads, no tracking. PaySwing does not use the internet: everything stays on your phone. Export a backup file whenever you like and restore it on a new phone.
```

## Release notes, 1.0.0 (max 500)

```text
First release of PaySwing.
- Safe to spend today, with bills and a buffer set aside
- Bills and recurring payments with reminders
- Bad month mode to trim non-essentials
- Quick add for spending and income
- Income sources with a forecast
- Monthly insights by category
- Export, import and delete your data
Everything stays on your phone. No account, no ads, no tracking.
```

## Category and tags

- **App category:** Finance
- **Tags** (choose from Play Console's list, up to 5): Budgeting, Personal
  finance, Money management, Expense tracker, Bill reminders
- **Content rating:** answer the questionnaire as a finance utility with no
  user-generated content, no sharing between users, no purchases, no ads.
  The expected result is Everyone (PEGI 3, ESRB Everyone).
- **Target audience:** 18 and over.
- **Contains ads:** No. **In-app purchases:** None.

## Contact and links

- **Contact email:** `[YOUR-SUPPORT-EMAIL]`
- **Website (optional):** `[YOUR-WEBSITE-URL]`
- **Privacy policy URL:** `[PRIVACY-POLICY-URL]`. Host `privacy_policy.md`
  as a public web page (for example on GitHub Pages) and paste its link.

## Data safety form

The release build removes the INTERNET permission, so the app cannot send
data anywhere.

| Question | Answer |
|---|---|
| Does your app collect or share any of the required user data types? | **No** |
| Is all of the user data collected by your app encrypted in transit? | Not applicable: no data is collected or sent |
| Do you provide a way for users to request that their data is deleted? | Not applicable: nothing is collected. In the app, Settings > Delete all data removes everything on the phone |
| Data collected | None |
| Data shared | None |
| Independent security review | No |

Notes for reviewers, if asked:
- Data is stored only in the app's private storage on the device, and
  Android cloud backup and device transfer are switched off for it.
- Export creates a JSON file only when the user chooses to save or share it.
  The user picks where it goes.
- Notification permission is used only for local bill reminders.

## Release history

| Version | Date | Notes |
|---|---|---|
| 1.0.0 (1) | `[RELEASE-DATE]` | First release. See release notes above. |

When you release an update, add a row, raise `version:` in `pubspec.yaml`
(for example `1.0.1+2`), and update `AppConstants.version`.

## Graphics

- App icon (512 x 512): `graphics/icon-512.png`, made from the launcher icon.
- Feature graphic (1024 x 500): make one with the prompt in
  `assets_prompts.md`.
- Phone screenshots (1080 x 1920): run `screenshots/capture.sh`.
