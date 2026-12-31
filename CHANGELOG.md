# Changelog

## 1.2.0+23 — Stage 2 Security & Polish (2026-12-31)
- **Public Leak Fixes:**
  - Removed hardcoded Google API key and bearer token from `lib/services/audiobook/audiobook_scraper_service.dart`; switched to optional `--dart-define=AUDIONEST_API_KEY` and `--dart-define=AUDIONEST_SEARCH_TOKEN` with graceful empty guards.
  - Removed hardcoded fallback Google API key from `lib/services/music/youtube_audio_extractor.dart`; switched to optional `--dart-define=YOUTUBE_INNERTUBE_API_KEY` while preserving dynamic `INNERTUBE_API_KEY` extraction.
- **UI Polish:**
  - Added subtle 1px hairline framing around `VyseMark` in `lib/widgets/common.dart` for crisp separation on AMOLED dark surfaces.
  - Added custom `VyseMark` icon and `com.shadowguarda.vysemedia` subtitle to `_AboutTab` in `lib/screens/profile/profile_page.dart`.
  - Documented Stage 2 UI audit and refinements in `docs/UI_IMPROVEMENTS.md`.

## 1.2.0+23 — Stage 1 Initial Transformation (2026-12-31)
- Integrated user-supplied custom icon artwork across Android legacy mipmaps (`mdpi`–`xxxhdpi`), adaptive icons (`mipmap-anydpi-v26`), Android 13+ monochrome themed icon, splash screen drawable, Android TV Leanback banner, `VyseMark`, `intro_screen.dart` (clean sheen sweep without helmet eye-blade overlay), and `profiles_page.dart`.
- Preserved untouched original icon artwork in `assets/brand/custom_icon_original.jpg` and `branding/custom_icon_original.jpg`.
- Updated Android `applicationId` to `com.shadowguarda.vysemedia` (keeping Kotlin `namespace = com.vyse.vyse_tv` for native/JNI compatibility).
- Eliminated startup white flash in OS light mode with dark cinematic `LaunchTheme` / `NormalTheme` (`#09090D`).
- Added optional `android/key.properties` release signing support with safe debug fallback.
- Removed unused `flutter_svg` and `dart:ui` imports in `intro_screen.dart`, `profiles_page.dart`, and `common.dart`.
- Added `.github/workflows/android-build.yml` and `.github/workflows/android-release.yml` for automated ARM64 CI/CD with SHA-256 checksums and `libvysetv_llama.so` symbol verification.
- Fixed Gradle Kotlin DSL `java.util.Properties` import shadowing in `android/app/build.gradle.kts`.
