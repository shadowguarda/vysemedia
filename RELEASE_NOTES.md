# Release Notes — VyseMedia v1.4.0 (Android ARM64)

## What's New in v1.4.0
- **Android 13/14+ Predictive Back Gesture** enabled natively across the app.
- **Diagnostics & Licences Panel** in Settings → About:
  - Live **Artwork memory cache** readout (image count + MB in RAM) with one-tap **Clear**.
  - **Media engine** readout (`libmpv + FFmpeg 8.0.1 + libdovi · Media3 ExoPlayer 1.11.0 · libass`).
  - Built-in **Open-source licences** viewer (`GPL-3.0` + all bundled third-party notices).
- Built on **`v1.3.0`'s verified 91 MB lean ARM64-only build** (55% smaller than the original 202 MB APK) with **zero new dependencies**.

## Supported Architecture & Signing
- **Android ARM64 (`arm64-v8a`)**, Android 7.1+ (`minSdk 25`), phones, tablets, and Android TV.
- Signed with the same independent **RSA-4096 PKCS12 release keystore** as `v1.3.0` (seamless in-place upgrade!).
