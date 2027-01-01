# Stage 3 Research Report

## Reference Projects Audited
1. **Plezy (`edde746/plezy`, GPL-3.0):** Already forms the core of `lib/mpv/`, `lib/media_servers/`, and `lib/dpad/`.
2. **Streamyfin (`streamyfin/streamyfin`, MPL-2.0):** Inspected for Jellyfin MPV playback UX, custom home collections, and offline downloads; VyseMedia already supports native MPV + Media3 + `HomeLook` customization + downloads without needing new runtime dependencies.
3. **Findroid (`jarnedemeulemeester/findroid`, GPL-3.0):** Referenced for clean Android media UX patterns and ARM64-only lean packaging practices.
4. **Next Player (`anilbeesetti/nextplayer`, GPL-3.0):** Referenced for gesture controls, subtitle preferences, and lean Android playback architecture.
5. **Android & Flutter App Size Guidance (`docs.flutter.dev/perf/app-size`):** Confirmed that transitive AAR native libraries (`armeabi-v7a`, `x86`, `x86_64`) must be explicitly stripped via `packaging.jniLibs.excludes` in addition to `ndk.abiFilters` to guarantee a lean `arm64-v8a` APK.
