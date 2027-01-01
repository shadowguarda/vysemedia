# Release Notes — VyseMedia v1.3.0 (Android ARM64)

## Highlights
- **Independent Identity:** `VyseMedia` (`com.shadowguarda.vysemedia`) with your custom icon across launcher, adaptive, Android 13+ monochrome themed, splash, Android TV banner, and in-app branding surfaces.
- **Leaner ARM64-Only Build:** Explicitly strips unused `armeabi-v7a`, `x86`, and `x86_64` transitive native libraries via `packaging.jniLibs.excludes` + `ndk.abiFilters`, with R8 code/resource shrinking, `--obfuscate`, `--split-debug-info`, and `--tree-shake-icons`.
- **Signed Release:** Built and signed ephemerally via GitHub Actions using an independent RSA-4096 PKCS12 keystore stored exclusively in GitHub Secrets.
- **Security Hardened:** Removed hardcoded Google `AIzaSy` keys and Audionest bearer token (now optional `--dart-define` values).
- **Quality of Life:** Dark zero-flash startup theme (`#09090D`), crisp hairline `VyseMark` framing, and one-tap **Copy** build info in Settings → About.

## Supported Architecture
- **Android ARM64 (`arm64-v8a`)**, Android 7.1+ (`minSdk 25`), phones, tablets, and Android TV.

## Installation
1. Download `VyseMedia-v1.3.0-arm64-v8a.apk` from this release.
2. Verify the SHA-256 checksum against `VyseMedia-v1.3.0-arm64-v8a.apk.sha256`.
3. Install on an `arm64-v8a` Android device.

## Known Limitations
- Account server, Watch Party, and auto-updater are disabled unless you supply your own `SERVER_CONFIG` secret.
- Physical device runtime testing was not performed in the remote build VM.
