# Release Notes — VyseMedia v1.5.0 (Android ARM64)

## What's New in v1.5.0
- **Dual Subtitles Fixed on mpv:** Fixed an inverted `_notMpv` flag that previously hid Dual Subtitles on mpv playback.
- **Dialogue Boost (0–12 dB):** Unlocked the latent `centerBoostDb` voice clarity engine in both mpv and Media3 ExoPlayer with a new **Dialogue boost** stepper in the Audio menu.
- **Persistent Snapshots:** Player screenshots now save to persistent `Pictures/VyseMedia/Snapshots` instead of temporary cache.
- **Watch Statistics & Insights Dashboard:** Purely local stats accessible from the chart button in **Watch History** (titles watched, finished, tracked hours, episodes logged, 30-day active days, streak, completion rate, and Movies/Series/Anime breakdown).
- **Details Page Fixes & Links:** Unmapped genre chips now open **Search** instead of a dead-end dialog; added **TMDB / IMDb** and **Copy link** action chips.
- **Zero new `pubspec.yaml` dependencies** — retains the lean **~91 MB** `arm64-v8a` APK and same **RSA-4096 PKCS12** release keystore for seamless upgrade from `v1.4.0`.
