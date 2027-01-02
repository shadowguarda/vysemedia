# Changelog

## 1.8.0+29 — GitHub Releases Updater, Crash Log Viewer & Custom Collections (2027-01-02)
- **In-App GitHub Releases Update Checker (`lib/data/updates/github_update_checker.dart`, `lib/screens/profile/profile_page.dart`):** Queries `api.github.com/repos/shadowguarda/vysemedia/releases/latest` (no auth required), compares semver tags, and opens a dialog with changelog + direct **Download APK / Open release** link.
- **Local Crash Log Capture & Viewer (`lib/core/logs/crash_log.dart`, `lib/main.dart`, `lib/screens/profile/profile_page.dart`):** Hooks `FlutterError.onError` and `PlatformDispatcher.instance.onError`, redacts `Bearer` tokens and query secrets, caps logs at 8 KB, persists the last crash locally, and adds **View / Copy / Clear** in **Settings → About → Diagnostics & licences**.
- **Custom Collections Store (`lib/data/catalog/custom_lists.dart`):** Local JSON-exportable named collections model with deduplication and export/import round-trip.
- **Unit tests:** Added `test/crash_log_test.dart`, `test/github_update_checker_test.dart`, and `test/custom_lists_test.dart` (**11/11 tests passing**).

## 1.7.0+28 — Profiles Toggle, Custom Avatars & YouTube Music Server (2027-01-02)
- Published signed `v1.7.0` GitHub Release (`Latest`).
- Added 6 uploaded monochrome profile avatars (+ app icon), `Show "Who's watching?" on startup` switch, and YouTube Music server status/refresh panel.

## 1.6.0+27 — Power-User Player Upgrades (2027-01-01)
- Added A–B Repeat Loop, interactive Chapters menu & `PageUp`/`PageDown` hotkeys, Keyboard shortcuts cheatsheet (`?`), and `TrackMemory` LRU store.
