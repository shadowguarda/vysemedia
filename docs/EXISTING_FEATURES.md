# Existing Features Inventory

All features below exist in the upstream `v1.2.0+23` (`cba88bc`) codebase and are preserved without unnecessary rewrites:

- **Media Playback (`lib/mpv/`, `android/app/src/main/cpp/`):** Dual-engine playback combining pinned `mpv-android` AAR (libmpv + FFmpeg 8.0.1 + libdovi Dolby Vision) and Media3 ExoPlayer 1.11.0 (HLS, DASH, Cronet, OkHttp DoH, FFmpeg audio decoder, `libass` subtitle rendering).
- **Upscaling Shaders (`assets/shaders/`):** Anime4K, ArtCNN, NVIDIA Image Scaling, and custom `liquid_lens.frag` / `liquid_top.frag` Liquid Glass UI shaders.
- **Media Servers (`lib/media_servers/`):** Full Plex, Jellyfin, and Emby integration (auth, library browsing, playback, progress sync).
- **Content Modules (`lib/screens/` & `lib/data/`):** Home, Discover, Search, Details, Library, Anime, Manga, Light Novels (incl. local EPUB), Music, Audiobooks, Radio, Live TV / IPTV, Telegram (`mtflute`), Watch Party (LiveKit/WebRTC + PocketBase hooks), LAN Bubble Sync, Downloads, TorrServer, Usenet.
- **Subtitles & AI Sync (`lib/data/subtitles/`, `packages/vyse_whisper`):** Whisper.cpp + Silero VAD v6.2.0 voice detection for automatic subtitle synchronization.
- **Trackers (`lib/data/trackers/`):** AniList, MyAnimeList, Trakt, Simkl, and optional WeTrakr.
- **Navigation & TV (`lib/dpad/`):** Complete D-pad focus memory, locked hubs, transport keys, Leanback banner and launcher intent.
- **Localization (`assets/lang/`):** 22 interface languages including RTL support (`IBMPlexSansArabic`).
- **Customization & Settings (`lib/screens/profile/`):** Liquid Glass Ultra quality, ambient light, dynamic color (Material You), Inter typography, custom backgrounds, theme style/accent, player and subtitle settings.
