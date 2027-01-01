# Build Status

- **Base Commit:** `cba88bc` (`VyseTV 1.2.0+23`)
- **Current Version:** `1.3.0+24` (`v1.3.0`)
- **App Name / Application ID:** `VyseMedia` / `com.shadowguarda.vysemedia`
- **Target ABI:** `arm64-v8a` only (`packaging.jniLibs.excludes` + `ndk.abiFilters`)
- **Signing:** Independent RSA-4096 PKCS12 keystore configured in GitHub Actions Secrets (`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD`, `KEY_ALIAS`).
- **Security Scan:** Clean — 0 hardcoded `AIzaSy` keys or `Bearer` tokens.
- **CI Workflow:** `.github/workflows/android-build-and-release.yml` (Flutter `3.47.1`, Java 21, `ubuntu-24.04`).
- **Status:** Triggering signed `v1.3.0` ARM64 production release on GitHub Actions.
