# Release Notes — VyseMedia v1.8.0 (Android ARM64)

## What's New in v1.8.0
- **In-App GitHub Releases Update Checker:** Tap **Check** next to **GitHub Releases** in **Settings → About** to check `shadowguarda/vysemedia` for newer ARM64 APK releases, view the changelog, and download directly (no account or private server required).
- **Local Crash Log Capture & Viewer:** Uncaught errors are now saved locally (with automatic token/secret redaction, capped at 8 KB) and can be viewed, copied, or cleared in **Settings → About → Last crash report**.
- **Custom Collections Store:** Added `CustomLists` local named collections engine with deduplication and JSON export/import support (ready for future UI surfaces).
- **Zero new `pubspec.yaml` dependencies** — retains the lean **~91 MB** `arm64-v8a` APK and same **RSA-4096 PKCS12** release keystore for seamless upgrade from `v1.7.0`.
