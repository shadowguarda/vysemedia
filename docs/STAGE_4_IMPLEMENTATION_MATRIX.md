# Stage 4 Implementation Matrix

| Ecosystem Area | Status | Stage 4 Action |
| :--- | :--- | :--- |
| **Universal Organization & Playlists** | Existing (`library/`, `details/`, `trackers/`) | Preserved intact |
| **Subtitle Ecosystem** | Existing (`subtitle_style.dart`, `whisper_sync.dart`, `libass`) | Preserved intact |
| **Playback Automation** | Existing (`lib/mpv/`, `up_next.dart`, `continue_watching.dart`) | Preserved intact |
| **Media Tracking** | Existing (`lib/data/trackers/`) | Preserved intact |
| **Personal Dashboard / Home** | Existing (`home_page.dart`, `home_look.dart`, `hero_carousel.dart`) | Preserved intact |
| **Connection Management** | Existing (`lib/media_servers/`, `servers/`) | Preserved intact |
| **Backup & Restore** | Existing (`settings_backup.dart`, `backup_settings.dart`) | Preserved intact |
| **Android 13/14+ Predictive Back** | Missing | **Added `android:enableOnBackInvokedCallback="true"`** |
| **Artwork Memory Cache Control** | Missing in About UI | **Added live RAM image count/MB readout + Clear button** |
| **Open-Source Licenses Viewer** | Missing in About UI | **Added native `showLicensePage` viewer with custom icon** |
| **Media Engine Diagnostics** | Missing in About UI | **Added engine summary row (`libmpv + FFmpeg 8.0.1 + libdovi · Media3 1.11.0 · libass`)** |
| **Signed ARM64 Lean Release** | `v1.3.0` (`91 MB`, 55% smaller!) | **Bumped to `v1.4.0+25` and triggered signed release** |
