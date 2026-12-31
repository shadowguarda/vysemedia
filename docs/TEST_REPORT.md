# Test Report

## Automated Checks Performed Locally
- **Public Leak Scan (`rg`):** Clean — 0 remaining `AIzaSy` Google API keys or hardcoded `Bearer` tokens across `lib/` and `android/`.
- **`dart analyze lib/services/audiobook/audiobook_scraper_service.dart lib/services/music/youtube_audio_extractor.dart`:** **Passed (exit code 0, 0 issues).**
- **`dart analyze lib/widgets/common.dart lib/screens/profile/profile_page.dart lib/screens/shell/intro_screen.dart lib/screens/profiles/profiles_page.dart`:** **Passed (exit code 0, 0 errors, 0 warnings).** Only `info` notices for Flutter 3.47+ `material_ui` deprecation (CI pins Flutter `3.47.1`).
- **Custom Icon Assets:** Verified all legacy mipmaps, adaptive foreground, Android 13+ monochrome themed icon, splash drawable, Android TV Leanback banner, `assets/brand/custom_icon.png`, and untouched `assets/brand/custom_icon_original.jpg`.

## Remote CI Verification (GitHub Actions)
- Built via `.github/workflows/android-build.yml` on `ubuntu-24.04` (Java 21, Flutter `3.47.1`, recursive submodules `whisper.cpp` & `llama.cpp`, `libvysetv_llama.so` 6-symbol verification, SHA-256 checksum).

## Physical Device / Emulator Status
- No physical Android device or emulator is attached in this remote VM, so runtime installation and manual playback checks are not claimed as executed.
