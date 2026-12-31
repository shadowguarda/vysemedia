# Dependency Audit

## Core Native & Media Dependencies
- `edde746:mpv-android` AAR: pinned in `mpv-build.lock.json` and verified via `android/gradle/verification-metadata.xml` SHA-256.
- `androidx.media3:*:1.11.0`: ExoPlayer, HLS, DASH, Session, Cronet (`143.7445.0`), OkHttp DoH (`4.12.0`).
- `desugar_jdk_libs:2.1.4`: Java 17/21 desugaring for `flutter_local_notifications`.
- Local packages (`packages/`): `torrserver_flutter`, `vyse_usenet`, `vyse_whisper`, `vyse_webos`, `mobile_scanner_stub`, `screen_brightness_windows`.

## Dart Dependencies Highlight
- Networking & Media: `http`, `cached_network_image`, `flutter_cache_manager`, `web_socket_channel`, `audioplayers`, `wakelock_plus`, `connectivity_plus`.
- Auth, Storage & Security: `flutter_secure_storage`, `shared_preferences`, `crypto`, `pointycastle`, `mtflute`.
- UI & Design: `google_fonts`, `dynamic_color`, `flutter_svg`, `qr_flutter`, `cupertino_icons`.

## Hygiene Notes
- Removed unused `flutter_svg` imports from `lib/screens/profiles/profiles_page.dart` and `lib/screens/shell/intro_screen.dart`.
- No new runtime dependencies were added, keeping the APK lean and compatible with `pubspec.lock`.
