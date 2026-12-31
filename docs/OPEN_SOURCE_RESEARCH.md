# Open-Source Research & Component Selection

| Project | Role / Inspiration | License | Status in Project |
| :--- | :--- | :--- | :--- |
| **VyseTV** (`ayman707-ux/vysetv`) | Primary codebase & architecture | GPL-3.0 | Base repository (`cba88bc`) |
| **Plezy** (`edde746/plezy`) | Flutter Plex/Jellyfin/Emby engine, `mpv-android` AAR & D-pad focus architecture | GPL-3.0 | Already integrated in `lib/media_servers/`, `lib/mpv/`, `lib/dpad/` |
| **libdovi** (`edde746/libdovi-builds`) | Dolby Vision RPU handling for Android native playback | MIT | Pinned & SHA-256 verified in Gradle |
| **FFmpeg 8.0.1** | Shared native codecs across mpv and Media3 adapter | LGPL/GPL | Headers pinned & SHA-256 verified in Gradle |
| **whisper.cpp** (`ggml-org/whisper.cpp`) | On-device speech-to-text for auto subtitle sync | MIT | Git submodule (`third_party/whisper.cpp`) |
| **llama.cpp** (`ggml-org/llama.cpp`) | Local LLM submodule used by native build | MIT | Git submodule (`third_party/llama.cpp`) |
| **Silero VAD v6.2.0** | Voice activity detection for subtitle alignment | MIT | Bundled in `assets/models/silero/` |
| **Anime4K / ArtCNN / NVIDIA Image Scaling** | GLSL real-time upscaling shaders | MIT | Bundled in `assets/shaders/` |
| **Android 13+ Adaptive & Monochrome Icons** | Official Android adaptive icon spec (`mipmap-anydpi-v26`) | Apache-2.0 | Implemented natively with no extra pub dependency |

## Decision Summary
Rather than adding redundant pub packages (e.g., `flutter_launcher_icons`), all launcher, adaptive, monochrome themed, splash, and Android TV banner assets were generated directly from the user's supplied artwork using Pillow and native Android XML resources.
