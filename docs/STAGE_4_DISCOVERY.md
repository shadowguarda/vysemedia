# Stage 4 Open-Source Discovery

## Verified Existing Platform Capabilities
Before adding anything, the `v1.3.0+24` repository was audited to avoid duplicating existing subsystems:
- **APK Size Result (Verified in `v1.3.0`):** **`202 MB` → `91 MB` (`55% reduction`)** signed with RSA-4096 PKCS12 release keystore (`8b173b9459a2037f29ebaffe34d05c721fb2e1ad865f8dd2f9173b9411456aef`).
- **Already Present & Preserved:**
  - Dual playback engines (`mpv-android` + Media3 ExoPlayer 1.11.0 + `libdovi` + FFmpeg 8.0.1 + `libass`).
  - Scoped JSON Backup & Restore (`lib/data/account/settings_backup.dart`, `lib/screens/profile/backup_settings.dart`).
  - Full tracking integrations (Trakt, Simkl, AniList, MAL, optional WeTrakr).
  - Full D-pad Android TV navigation (`lib/dpad/`), Anime/Manga/Novels/Music/Audiobooks/Radio/Live TV/Telegram/Downloads/Usenet/TorrServer.
  - Subtitle styling + Whisper.cpp + Silero VAD v6.2.0 automatic sync.

## Stage 4 Additions (Zero Extra Dependencies)
1. **Android 13/14+ Predictive Back Gesture** (`android:enableOnBackInvokedCallback="true"` in `AndroidManifest.xml`).
2. **In-App Open-Source Licenses Viewer** (`showLicensePage` with custom `VyseMark` icon and GPL-3.0 legalese inside `_AboutTab`).
3. **Live Artwork Memory Cache Diagnostics & Clear Tool** (`PaintingBinding.instance.imageCache.currentSize` / `currentSizeBytes` + instant `clear()` / `clearLiveImages()` inside `_AboutTab`).
4. **Media Engine Summary Row** (`libmpv + FFmpeg 8.0.1 + libdovi · Media3 ExoPlayer 1.11.0 · libass`).
