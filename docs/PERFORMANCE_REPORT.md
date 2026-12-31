# Performance Report

## Optimizations & Existing Safeguards Preserved
- **Zero-Flash Dark Launch:** `android/app/src/main/res/values/styles.xml` now uses `Theme.Black.NoTitleBar` and `#09090D` background across both light and dark OS modes.
- **ARM64 Native Packaging:** `useLegacyPackaging = true` and `pickFirsts.add("lib/*/libc++_shared.so")` keep `libmpv`, `FFmpeg 8.0.1`, `libdovi`, and `TorrServer` properly unpacked and conflict-free.
- **R8 / ProGuard Preservation:** `android/app/proguard-rules.pro` preserves JNI-reflected Media3 FFmpeg audio/video decoders and `AssMatroskaExtractor` fields so release builds never silently drop TrueHD/DTS-HD/ASS playback.
- **Lightweight Icon Rendering:** `VyseMark`, `intro_screen.dart`, and `profiles_page.dart` use a pre-sized `512x512` raster PNG (`custom_icon.png`) with `ClipRRect` instead of runtime SVG parsing on every frame and without painting `_EyesPainter` on the splash frame.
- **Pending Device Profiling:** Frame timing (`flutter run --profile`) and memory benchmarks require a physical ARM64 Android device or emulator.
