# Build Status

- **Base Commit:** `cba88bc` (`VyseTV 1.2.0+23`)
- **Application ID:** `com.shadowguarda.vysemedia`
- **Target ABI:** `arm64-v8a`
- **Security Scan:** Clean — removed both hardcoded Google `AIzaSy` API keys and hardcoded Audionest bearer token (now read via optional `--dart-define`).
- **CI Workflow:** `.github/workflows/android-build.yml` (Flutter `3.47.1`, Java 21, `ubuntu-24.04`)
- **Release Workflow:** `.github/workflows/android-release.yml`
- **Status:** Stage 2 polish & leak fixes committed; awaiting latest GitHub Actions ARM64 build verification.
