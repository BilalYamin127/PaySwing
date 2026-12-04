# Store screenshots

These screenshots come from the real app, not from mockups. An
integration test (`integration_test/store_screenshots_test.dart`) opens
PaySwing on a phone or emulator with the built-in demo data and captures 8
screens. A script then adds the teal background, phone outline and caption.

## Steps

1. Connect a phone with USB debugging on, or start an emulator. A Pixel-size
   screen (1080 x 2400) works best. Check that Flutter sees it:

   ```bash
   flutter devices
   ```

2. From the project root, run:

   ```bash
   store_listing/screenshots/capture.sh
   ```

   If more than one device is attached, pass its id:
   `store_listing/screenshots/capture.sh <deviceId>`.

   On Windows, run the same commands from Git Bash. Or run the `flutter
   drive` line from `capture.sh` yourself, then
   `python3 store_listing/screenshots/frame.py`.

3. Check the results:
   - `raw/`: untouched screen captures.
   - `framed/`: 1080 x 1920 images, ready to upload as phone screenshots.

The test uses a throwaway in-memory database and a fixed date (14 May 2026),
so it never touches the data on the device and every run shows the same
numbers. It schedules no reminders.

## The 8 frames

| File | Screen | Caption |
|---|---|---|
| 01_home | Today: safe to spend, buffer, bills before payday | Know what's safe to spend today |
| 02_explain | "How this is worked out" sheet | See exactly how it's worked out |
| 03_quick_add | Quick add with an amount typed | Add spending in seconds |
| 04_bills | Bills & recurring, grouped by status | Bills covered before payday |
| 05_income | Income sources, forecast and history | Forecast uneven income calmly |
| 06_insights | This month vs last, by category | Compare this month with last |
| 07_bad_month | Today with Bad month mode on | Bad month? Trim non-essentials |
| 08_your_data | Settings: export, import, delete | Your data stays on your phone |

## Rules

- The screen part of each frame must stay the untouched capture. AI tools
  (see `../assets_prompts.md`) may only make the background, device frame
  and caption styling.
- Captions are 6 words or fewer and only describe features the app has.
- If the UI changes, run `capture.sh` again rather than editing images.
