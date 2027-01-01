# Changelog

## 1.4.0+25 — Stage 4 Media Ecosystem & Diagnostics (2027-01-01)
- **Android 13/14+ Predictive Back:** Enabled `android:enableOnBackInvokedCallback="true"` in `AndroidManifest.xml`.
- **Diagnostics & Licences Section (`_AboutTab`):**
  - Added **Media engine** summary row (`libmpv + FFmpeg 8.0.1 + libdovi · Media3 ExoPlayer 1.11.0 · libass`).
  - Added **Artwork memory cache** live RAM readout (image count & MB) with one-tap **Clear** button.
  - Added **Open-source licences** viewer (`showLicensePage` with custom `VyseMark` icon & GPL-3.0 notice).
- Zero new runtime dependencies added; retains the **55% smaller ARM64-only build** (`91 MB` verified in `v1.3.0`).

## 1.3.0+24 — Stage 3 Production Release (2027-01-01)
- Published signed `v1.3.0` GitHub Release (`91 MB`, SHA-256 `8b173b9459a2037f29ebaffe34d05c721fb2e1ad865f8dd2f9173b9411456aef`).
- Updated Android launcher label to `VyseMedia` and added one-tap **Copy** build info in `_AboutTab`.
- Stripped unused `armeabi-v7a`, `x86`, and `x86_64` transitive native libs (`202 MB` → `91 MB`).
- Fixed `SIGPIPE` exit code `2` in CI and configured RSA-4096 PKCS12 release keystore secrets.

## 1.2.0+23 — Stages 1 & 2 (2026-12-31)
- Removed hardcoded Google API keys and Audionest bearer token.
- Integrated custom uploaded icon across launcher, adaptive, monochrome themed, splash, TV banner, and in-app brand surfaces.
- Set independent `applicationId = "com.shadowguarda.vysemedia"` and dark zero-flash launch theme (`#09090D`).
