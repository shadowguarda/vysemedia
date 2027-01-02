# Changelog

## 1.7.0+28 — Profiles Toggle, Custom Avatars & YouTube Music Server (2027-01-02)
- **6 Custom Profile Avatars (`assets/avatars/`, `lib/data/profiles/profiles.dart`, `lib/screens/profiles/profiles_page.dart`):** Bundled all 6 uploaded monochrome artworks (`pixel_phone.jpg`, `spider_lily.jpg`, `winged_cat.jpg`, `white_lily.jpg`, `crescent_moon.jpg`, `white_doves.jpg` — 179 KB total) plus the app icon in a new visual **Icon** picker inside the Create/Edit Profile dialog; persisted backward-compatibly on `Profile.avatar` (unit-tested in `test/profiles_avatar_test.dart`).
- **Profiles ON/OFF Toggle (`lib/screens/profile/profile_page.dart`, `lib/screens/profiles/profiles_page.dart`):** Added a **`Show "Who's watching?" on startup`** `Switch` right beneath **Profiles** in Settings → Account and updated the picker label to `"Ask when VyseMedia opens"`.
- **YouTube Music Server Panel (`lib/screens/music/music_page.dart`):** Added a dedicated **YouTube Music server** (`Icons.dns_rounded`) button in the Music header showing the active built-in endpoint (`https://music.youtube.com/youtubei/v1`), read-only signed-out `WEB_REMIX` client, audio extractor info, and one-tap **Refresh**.

## 1.6.0+27 — Power-User Player Upgrades (2027-01-01)
- Published signed `v1.6.0` GitHub Release.
- Added engine-agnostic **A–B Repeat Loop**, interactive **Chapters** menu & `PageUp`/`PageDown` hotkeys, **Keyboard shortcuts** cheatsheet (`?`), and `TrackMemory` LRU store.

## 1.5.0+26 — Flagship Player Unlocks & Watch Statistics (2027-01-01)
- Published signed `v1.5.0` GitHub Release.
- Fixed Dual Subtitles on mpv, unlocked Dialogue Boost 0–12 dB, persistent snapshots, genre search fallback, TMDB/IMDb + Copy link chips, and local Watch Statistics dashboard.
