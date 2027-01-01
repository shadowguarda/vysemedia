# Changelog

## 1.6.0+27 — Power-User Player Upgrades (2027-01-01)
- **Engine-Agnostic A–B Repeat Loop (`lib/screens/player/player_page.dart`):** Loop any scene, dialogue line, or music segment on both **mpv** and **Media3 ExoPlayer** (`R` hotkey or **Repeat A–B** in More menu: Set A → Set B → Clear).
- **Interactive Chapter Navigation Menu & Hotkeys (`lib/screens/player/player_page.dart`):** Tappable **Chapters** list in the More menu (using already-parsed `_chapters`) plus `PageUp`/`PageDown` chapter jumping with toast titles.
- **In-Player Keyboard Shortcuts Cheatsheet (`lib/screens/player/player_page.dart`):** Press `?` (`Shift+/`) or tap **Keyboard shortcuts** in the More menu to open a clean cheatsheet of all real working hotkeys.
- **Per-Series Track Memory LRU (`lib/data/playback/track_memory.dart`):** Capped 150-series LRU preference store for remembered audio/subtitle languages (covered by unit tests in `test/track_memory_test.dart`).

## 1.5.0+26 — Flagship Player Unlocks & Watch Statistics (2027-01-01)
- Published signed `v1.5.0` GitHub Release (built green in 10m05s).
- Fixed Dual Subtitles on mpv (`!_notMpv`), unlocked Dialogue Boost 0–12 dB (`centerBoostDb`), switched snapshots to persistent `Pictures/VyseMedia/Snapshots`, fixed unmapped genre chips → `SearchPage`, added TMDB/IMDb + Copy link chips, and shipped the local Watch Statistics & Insights dashboard.

## 1.4.0+25 — Stage 4 Media Ecosystem & Diagnostics (2027-01-01)
- Published signed `v1.4.0` GitHub Release (`91 MB`, SHA-256 `fb80727efa34573a2c9e961438b35f5d395aa3512d3e04a923793057af4e2125`).
- Enabled Android 13/14+ predictive back gesture, added Diagnostics & Licences panel (`showLicensePage`, live RAM artwork cache clear, media engine readout).

## 1.3.0+24 — Stage 3 Production Release (2027-01-01)
- Published signed `v1.3.0` GitHub Release (`91 MB`, **55% smaller** than original `202 MB`, SHA-256 `8b173b9459a2037f29ebaffe34d05c721fb2e1ad865f8dd2f9173b9411456aef`).
