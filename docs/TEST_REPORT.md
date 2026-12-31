# Test Report

## Automated Checks Performed Locally
- **`flutter pub get`:** Passed (resolved dependencies cleanly; restored `pubspec.lock` compatibility).
- **`dart analyze lib/widgets/common.dart lib/screens/shell/intro_screen.dart lib/screens/profiles/profiles_page.dart`:** **Passed (exit code 0, 0 errors, 0 warnings).** Only 3 `info` notices regarding `material_ui` deprecation introduced in Flutter 3.47+ (CI pins Flutter `3.47.1`).
- **Custom Icon Asset Generation:** Verified all generated files exist: legacy `mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png` & `ic_launcher_round.png`, adaptive `drawable-xxxhdpi/ic_launcher_foreground.png`, Android 13+ monochrome `drawable-xxxhdpi/ic_launcher_monochrome.png`, `mipmap-anydpi-v26/ic_launcher*.xml`, `drawable/splash_icon.png`, `drawable-xhdpi/tv_banner.png`, `assets/brand/custom_icon.png`, and untouched `assets/brand/custom_icon_original.jpg`.

## Remote CI Verification (GitHub Actions)
- Triggered via `.github/workflows/android-build.yml` on `ubuntu-24.04` with Java 21, Flutter `3.47.1`, recursive submodules (`whisper.cpp`, `llama.cpp`), ARM64 APK compilation, `libvysetv_llama.so` 6-symbol verification, and SHA-256 checksum generation.

## Physical Device / Emulator Status
- No physical Android device or emulator is attached in this remote VM, so runtime installation and manual playback checks are not claimed as executed.
- Download the verified ARM64 APK artifact from GitHub Actions to install and test on an `arm64-v8a` Android device.
