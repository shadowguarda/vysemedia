# Changelog

## 1.3.0+24 — Stage 3 Production Release (2027-01-01)
- **Independent Branding Complete:** Updated Android launcher label to `VyseMedia` (`AndroidManifest.xml`) and `_AboutTab` section header to `VyseMedia`.
- **Diagnostics QoL:** Added one-tap **Copy** build info button in `_AboutTab` (`VyseMedia <version> (com.shadowguarda.vysemedia, arm64-v8a)`).
- **Major APK Size Reduction:** Added `packaging.jniLibs.excludes += listOf("lib/armeabi-v7a/**", "lib/x86/**", "lib/x86_64/**")` in `android/app/build.gradle.kts` to strip unused transitive AAR native libraries alongside `ndk.abiFilters`, R8 minification, resource shrinking, `--obfuscate`, and `--tree-shake-icons`.
- **CI/CD Fix & Signed Release:** Fixed `SIGPIPE` exit code `2` in `.github/workflows/android-build-and-release.yml` verification step; configured genuine RSA-4096 PKCS12 release keystore & CSPRNG passwords in GitHub Actions Secrets.

## 1.2.0+23 — Stages 1 & 2 (2026-12-31)
- Removed hardcoded Google API keys and Audionest bearer token (`audiobook_scraper_service.dart`, `youtube_audio_extractor.dart`).
- Integrated custom uploaded icon across legacy mipmaps, adaptive icons, Android 13+ monochrome themed icon, splash screen, Android TV Leanback banner, `VyseMark`, `intro_screen.dart`, and `profiles_page.dart`.
- Set independent `applicationId = "com.shadowguarda.vysemedia"` and dark zero-flash launch theme (`#09090D`).
- Consolidated CI/CD into `.github/workflows/android-build-and-release.yml`.
