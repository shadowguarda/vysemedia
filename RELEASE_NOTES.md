# Release Notes — VyseMedia v1.6.0 (Android ARM64)

## What's New in v1.6.0
- **A–B Repeat Loop (mpv + Media3):** Loop any scene, dialogue line, or music segment using the `R` key or **Repeat A–B** in the player's More menu (Set A → Set B → Clear).
- **Interactive Chapter Menu & Hotkeys:** Browse and tap any chapter directly from the player's **Chapters** list in the More menu, or jump with `PageUp` / `PageDown`.
- **Keyboard Shortcuts Cheatsheet:** Press `?` or open **Keyboard shortcuts** in the More menu to view all active hotkeys.
- **Per-Series Track Memory Store:** Added `TrackMemory` (capped 150-series LRU preference store for audio/subtitle tracks, covered by unit tests).
- **Zero new `pubspec.yaml` dependencies** — retains the lean **~91 MB** `arm64-v8a` APK and same **RSA-4096 PKCS12** release keystore for seamless upgrade from `v1.5.0`.
