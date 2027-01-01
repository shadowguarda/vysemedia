# Test Report

## Verified Release Baseline (`v1.3.0`)
- **GitHub Release:** [`v1.3.0`](https://github.com/shadowguarda/vysemedia/releases/tag/v1.3.0) (published & signed)
- **APK Size:** **`91 MB`** (reduced from `202 MB`, **55% smaller!**)
- **SHA-256:** `8b173b9459a2037f29ebaffe34d05c721fb2e1ad865f8dd2f9173b9411456aef`
- **Signing:** Independent RSA-4096 PKCS12 release keystore (GitHub Secrets)

## Stage 4 (`v1.4.0+25`) Automated Checks
- **`dart analyze lib/screens/profile/profile_page.dart`:** **Passed (exit code 0, 0 errors, 0 warnings).**
- **Public leak scan:** Clean — 0 hardcoded `AIzaSy` keys or `Bearer` tokens.
- **Physical device test:** Not performed (no device/emulator attached in this remote VM).
