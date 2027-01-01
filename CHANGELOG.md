# Changelog

## 1.5.0+26 — Flagship Player Unlocks & Watch Statistics (2027-01-01)
- **Fixed Dual Subtitles on mpv (`lib/screens/player/player_page.dart`):** Fixed inverted `_notMpv` flag → `!_notMpv` so Dual Subtitles work on mpv instead of being hidden.
- **Unlocked Dialogue Boost 0–12 dB (`lib/data/app_settings.dart`, `lib/screens/player/player_page.dart`):** Wired the existing `centerBoostDb` engine parameter (both mpv and Media3 ExoPlayer) to a new `Dialogue boost` stepper in the Audio menu (`Off`, `+1` to `+12 dB`).
- **Persistent Snapshots (`lib/screens/player/player_page.dart`):** `_takeSnapshot()` now saves PNGs into persistent `Pictures/VyseMedia/Snapshots` on Android (documents fallback elsewhere) instead of ephemeral `Directory.systemTemp`.
- **Unmapped Genre Chip Fix (`lib/screens/details/details_page.dart`):** Routes unmapped genre chips to `SearchPage` instead of the `comingSoon()` dead-end.
- **External Title Links (`lib/screens/details/details_page.dart`):** Added **IMDb / TMDB** and **Copy link** action chips in `_FactsPanel` using `media.tmdbUrl`.
- **Watch Statistics & Insights Dashboard (`lib/data/playback/watch_stats.dart`, `lib/screens/library/watch_stats_page.dart`, `lib/screens/library/history_page.dart`):** Purely local dashboard showing titles watched, finished, tracked hours, episodes logged, 30-day active days, streak, completion rate, and Movies/Series/Anime breakdown — covered by unit tests in `test/watch_stats_test.dart`.

## 1.4.0+25 — Stage 4 Media Ecosystem & Diagnostics (2027-01-01)
- Published signed `v1.4.0` GitHub Release (`91 MB`, SHA-256 `fb80727efa34573a2c9e961438b35f5d395aa3512d3e04a923793057af4e2125`).
- Enabled Android 13/14+ predictive back gesture, added Diagnostics & Licences panel (`showLicensePage`, live RAM artwork cache clear, media engine readout).

## 1.3.0+24 — Stage 3 Production Release (2027-01-01)
- Published signed `v1.3.0` GitHub Release (`91 MB`, **55% smaller** than original `202 MB`, SHA-256 `8b173b9459a2037f29ebaffe34d05c721fb2e1ad865f8dd2f9173b9411456aef`).
- Updated Android label to `VyseMedia`, stripped unused `armeabi-v7a`/`x86`/`x86_64` transitive native libs, configured RSA-4096 PKCS12 signing secrets.
