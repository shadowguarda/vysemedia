# Changelog

## 1.2.0+23 — Independent ARM64 Transformation (2026-12-31)
- Integrated user-supplied custom icon artwork across Android legacy mipmaps (`mdpi`–`xxxhdpi`), adaptive icons (`mipmap-anydpi-v26`), Android 13+ monochrome themed icon, splash screen drawable, Android TV Leanback banner, `VyseMark`, `intro_screen.dart` (clean sheen sweep without helmet eye-blade overlay), and `profiles_page.dart`.
- Preserved untouched original icon artwork in `assets/brand/custom_icon_original.jpg` and `branding/custom_icon_original.jpg`.
- Updated Android `applicationId` to `com.shadowguarda.vysemedia` (keeping Kotlin `namespace = com.vyse.vyse_tv` for native/JNI compatibility).
- Eliminated startup white flash in OS light mode with dark cinematic `LaunchTheme` / `NormalTheme` (`#09090D`).
- Added optional `android/key.properties` release signing support with safe debug fallback.
- Removed unused `flutter_svg` imports in `intro_screen.dart` and `profiles_page.dart`.
- Added `.github/workflows/android-build.yml` and `.github/workflows/android-release.yml` for automated ARM64 CI/CD with SHA-256 checksums and `libvysetv_llama.so` symbol verification.
- Added complete project audit, research, dependency, license, performance, and roadmap documentation under `docs/`.
