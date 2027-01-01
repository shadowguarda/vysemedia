# Stage 3 Feature Matrix

| Area | Existing Status | Stage 3 Action |
| :--- | :--- | :--- |
| **Discovery & Search** | Full Discover, TMDB, addon rows, recents, suggestions, spelling correction, voice search | Preserved intact |
| **Watchlist & Tracking** | AniList, MAL, Trakt, Simkl, optional WeTrakr, Continue Watching, watched marks | Preserved intact |
| **Media Player Engine** | Dual `mpv-android` + Media3 ExoPlayer 1.11.0 + `libdovi` + FFmpeg 8.0.1 + `libass` | Preserved intact |
| **Subtitles & AI Sync** | Whisper.cpp + Silero VAD v6.2.0 + subtitle styling | Preserved intact |
| **Downloads & Torrents** | Downloads page, TorrServer, Usenet engine | Preserved intact |
| **Manga / Novels / Music / Audiobooks / Live TV** | Full modules already present in `lib/screens/` & `lib/services/` | Preserved intact |
| **Backup & Restore** | Scoped JSON backup/restore (`settings_backup.dart`, `backup_settings.dart`, defaults to no-credentials) | Preserved intact |
| **Independent App Identity** | `applicationId` updated in Stage 1; `android:label` was still `VyseTV` | **Updated `android:label="VyseMedia"` & About header to `VyseMedia`** |
| **About & Diagnostics QoL** | Version display only | **Added `Copy` build info button (`VyseMedia <ver> (com.shadowguarda.vysemedia, arm64-v8a)`)** |
| **ARM64 APK Weight** | Fat transitive AAR libs (`armeabi-v7a`, `x86`, `x86_64`) leaked into APK | **Added `packaging.jniLibs.excludes` for non-`arm64-v8a` ABIs + R8 + `--obfuscate`** |
| **Release Signing** | Unsigned debug fallback previously | **Configured 4 GitHub Actions signing secrets (RSA-4096 PKCS12) — signed `v1.3.0` release** |
| **CI/CD Reliability** | `SIGPIPE` exit code `2` in verify step | **Fixed `set +o pipefail` subshell in `android-build-and-release.yml`** |
