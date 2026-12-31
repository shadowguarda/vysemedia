# Project Audit — VyseTV Transformation

- **Upstream source:** `https://gitlab.com/ayman707-ux/vysetv`
- **Upstream HEAD commit:** `cba88bc` (`VyseTV 1.2.0+23`)
- **Official reference:** `https://vysetv.cc/`
- **Target platform:** Android ARM64 (`arm64-v8a`, `minSdk 25`)
- **Independent Application ID:** `com.shadowguarda.vysemedia` (Kotlin `namespace` kept as `com.vyse.vyse_tv` for zero-breakage JNI/plugin compatibility)
- **License:** GPL-3.0 (see `LICENSE`)

## Repository Metrics (Verified)
- **Dart source files (`lib/`):** 673
- **Dart test files (`test/`):** 272
- **Interface languages (`assets/lang/*.json`):** 22
- **Bundled packages (`packages/`):** `mobile_scanner_stub`, `screen_brightness_windows`, `torrserver_flutter`, `vyse_usenet`, `vyse_webos`, `vyse_whisper`
- **Native submodules (`.gitmodules`):** `third_party/llama.cpp`, `third_party/whisper.cpp`

## Asset Comparison Note
- **Asset A (Source):** Cloned from GitLab (`cba88bc`).
- **Asset B (Reference APK):** Not uploaded in this session; audit and visual verification are grounded directly in the cloned source tree and `branding/screenshots/`.
- **Asset C (Custom Icon):** Uploaded JPEG (`736x736`) preserved at `assets/brand/custom_icon_original.jpg` and `branding/custom_icon_original.jpg`, and generated into all Android mipmap, adaptive foreground, Android 13+ monochrome themed, splash, TV banner, and in-app Flutter surfaces.

## Key Modifications Applied
1. **Custom Application Icon & Identity:** Integrated uploaded icon across legacy mipmaps, adaptive icons (`mipmap-anydpi-v26`), Android 13+ monochrome themed icon, dark splash screen, Android TV Leanback banner, `VyseMark`, `intro_screen.dart` (removed helmet eye-blade overlay so artwork stays clean), and `profiles_page.dart`.
2. **Independent Package ID:** Changed `applicationId` in `android/app/build.gradle.kts` to `com.shadowguarda.vysemedia`.
3. **Dark Launch Theme:** Updated `android/app/src/main/res/values/styles.xml` so the app opens directly on `#09090D` with zero white flash even in OS light mode.
4. **Clean Hygiene:** Created `lib/data/server_config.dart` and `lib/data/tracker_secrets.dart` from examples (gitignored, no private credentials hardcoded) and removed unused `flutter_svg` imports in `intro_screen.dart` and `profiles_page.dart`.
5. **CI/CD Automation:** Added `.github/workflows/android-build.yml` and `.github/workflows/android-release.yml` for automated ARM64 builds with Whisper JNI symbol checks and SHA-256 checksums.
