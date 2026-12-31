# Architecture Overview

```text
Flutter UI (lib/screens/, lib/widgets/, lib/dpad/)
 ├── Theme & Visual Engine: Liquid Glass shaders + Material You (dynamic_color) + Ambient Light
 ├── State & Storage: SharedPreferences, FlutterSecureStorage, local caches
 ├── Data Layer (lib/data/): Catalog, Sources, Anime, Manga, Novel, Music, Audiobooks, IPTV,
 │    Radio, Telegram (mtflute), Downloads, LAN Sync, Party, Trackers, Subtitles, Updates
 ├── Media Servers (lib/media_servers/): Plex / Jellyfin / Emby clients & auth services
 ├── Playback Layer (lib/mpv/):
 │    ├── Android native mpv-android AAR (libmpv + FFmpeg 8.0.1 + libdovi)
 │    └── Media3 ExoPlayer 1.11.0 (HLS/DASH/Session/Cronet/OkHttp DoH/libass)
 └── Native Bridges (packages/, android/app/src/main/cpp/):
      ├── libvysetv_llama.so (whisper.cpp + Silero VAD v6.2.0)
      ├── torrserver_flutter (torrent streaming engine, unpacked via useLegacyPackaging)
      └── vyse_usenet (Usenet streaming engine)
```

## Key Architectural Decisions
- **Reuse Over Rewrite:** Every working engine (`libmpv`, Media3, `libass`, `torrserver_flutter`, `vyse_usenet`, `lib/dpad`, `lib/media_servers`) is kept intact.
- **Safe Rebranding:** `applicationId` is changed to `com.shadowguarda.vysemedia` while `namespace` stays `com.vyse.vyse_tv` so JNI bindings and Kotlin package names stay 100% compatible.
- **Clean Server Separation:** `lib/data/server_config.dart` and `lib/data/tracker_secrets.dart` remain gitignored; empty defaults disable private official infrastructure gracefully.
