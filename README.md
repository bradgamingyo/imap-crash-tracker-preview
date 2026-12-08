# IMAP Crash Tracker — redesign preview

Private preview of the redesigned IMAP Crash Tracker. It reads live data from the existing worker,
but everything that would change data or alert drivers (send to zones, clear, corrections, position,
phone-alert sign-up) is blocked in this build (`PREVIEW = true` in app.js).

The live app (bradgamingyo/imap-crash-tracker) is not changed by this repository.
