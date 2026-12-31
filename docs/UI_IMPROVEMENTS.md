# Stage 2 UI & Polish Improvements

## Audit Summary (Existing Flagship Systems Preserved)
The repository already implements a cohesive, non-generic dark design system:
- **Color & Theme (`lib/core/theme.dart`):** `VyseColors` maps directly onto Material 3 `ColorScheme` with Material You (`dynamic_color`), light/dark parity, and custom accent support.
- **Home Experience (`lib/screens/home/`, `lib/widgets/hero_carousel.dart`, `lib/widgets/ambient.dart`):** Soft framed spotlight hero carousel with ambient light projection, `720ms easeInOutCubic` morph transitions, customizable `HomeLook` cards (Classic, Posters, Backdrops, Mixed), card scaling, hero toggle, category cards, title logos, poster names, and addon/plugin row toggles.
- **Search Experience (`lib/screens/search/search_page.dart`):** Recents, suggestions, trending, genres, spelling correction, voice search, and Top result spotlight with Movies / TV / People rows.
- **Visual & Performance Controls (`lib/widgets/liquid.dart`, `lib/core/lean.dart`, `lib/core/frame_timing.dart`):** Liquid Glass Ultra shaders (`liquid_lens.frag`, `liquid_top.frag`), adaptive `Lean` tiers for weaker TV hardware, and optional TV frame-timing readout.

## Stage 2 Changes Applied
1. **Security & Public Leak Remediation:**
   - Removed hardcoded Google API key and bearer token from `lib/services/audiobook/audiobook_scraper_service.dart` (now read via `--dart-define=AUDIONEST_API_KEY` and `--dart-define=AUDIONEST_SEARCH_TOKEN` with safe empty-check guards).
   - Removed hardcoded fallback Google API key from `lib/services/music/youtube_audio_extractor.dart` (now read via `--dart-define=YOUTUBE_INNERTUBE_API_KEY`; dynamic `INNERTUBE_API_KEY` extraction continues working normally).
2. **Icon Contrast & Framing (`lib/widgets/common.dart`):** Added a subtle 1px hairline border (`VyseColors.ink` at 14% alpha) around `VyseMark` so the monochrome custom icon maintains crisp edges against AMOLED `#09090D` dark surfaces.
3. **About Identity Header (`lib/screens/profile/profile_page.dart`):** Added the custom `VyseMark(size: 38)` icon and independent package identifier (`com.shadowguarda.vysemedia`) cleanly inside `_AboutTab`.
4. **Zero-Flash Launch (`android/app/src/main/res/values/styles.xml`):** Ensured `#09090D` dark splash/normal theme across both light and dark OS modes.
