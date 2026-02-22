# Performance Guidelines

## 1. UI & Animation Polish
*   Target 60/120 FPS. Impeller is enabled by default in newer Flutter versions to eliminate shader jank.
*   Avoid unnecessary widget rebuilds using `const` and `RepaintBoundary`.
*   Use `ListView.builder` for large lists; **never** use `shrinkWrap: true` in long lists.
*   Keep `build()` methods lightweight; perform zero logic inside them.

## 2. State & Rebuild Optimization
*   Use **Selector** instead of `Consumer` to limit rebuilds to specific fields.
*   Ensure Providers are scoped as close to their usage as possible.
*   Split large state into smaller, feature-focused Providers.

## 3. Map Optimization
*   Update only changed markers; avoid full map rebuilds.
*   Use marker clustering if displaying more than 50 points.
*   Throttle tracking updates (15–30 sec refresh).

## 4. API & Network
*   Use a single API client with global timeouts and retry logic.
*   Cache frequent API responses using `Dio` interceptors or similar.
*   Pause auto-refresh when the app is in the background.
*   Use **Isolates** (`compute` function) for parsing large JSON or GTFS data to keep the UI responsive.

## 5. Memory Management
*   Always `dispose` controllers, timers, and streams.
*   Optimize images (WebP format, proper sizing).
*   Test for memory leaks using Flutter DevTools.

## 6. App Size Optimization
*   Use `--split-per-abi` to reduce APK size by 30-60%.
*   Enable R8 shrinking and obfuscation in `android/app/build.gradle`.
*   Use **WebP** for images and **Lottie** for animations to minimize asset size.
*   Implement **Deferred Loading** for large, non-critical features (e.g., secondary transport modules).
*   Minimize dependencies; audit `pubspec.yaml` regularly for bloated packages.

## 7. Asset Management (Fonts & Images)

### Images & Illustrations
*   **Format:** Use **WebP** instead of PNG/JPG (reduces size by ~30%).
*   **SVGs:** Use `flutter_svg` for icons and simple illustrations to ensure infinite scalability without size bloat.
*   **Resolution:** Do not load 3x or 4x assets unless the UI requires that detail. Keep image dimensions close to their display size on screen.
*   **Network Images:** Always use `cached_network_image` to avoid repeated downloads and flicker.

### Typography
*   **Google Fonts:** Use the `google_fonts` package to fetch fonts dynamically (saves initial app size) or bundle only the specific weights (e.g., Regular 400, Bold 700) you need.
*   **Icon Fonts:** Use **Tree Shaking** (enabled by default) to ensure only used icons are bundled in the final binary.
*   **Limit Families:** Stick to 1-2 font families maximum to keep the app feeling cohesive and light.

### Animations
*   Use **Lottie** (JSON) or **Rive** for complex animations. They are significantly smaller and smoother than GIFs or video files.

### ABI Splitting Guide
*   **Command:** `flutter build apk --split-per-abi`
*   **Selection:** Match phone architecture to file:
    *   `app-arm64-v8a-release.apk`: Modern phones (64-bit).
    *   `app-armeabi-v7a-release.apk`: Older phones (32-bit).
    *   `app-x86_64-release.apk`: Emulators/Tablets.
*   **Verification:** Check architecture via `adb shell getprop ro.product.cpu.abi` or apps like **CPU-Z**.

---

## 8. Battery & Location Management
*   **Accuracy Control:** Request `LocationAccuracy.high` only during active live tracking. Use `medium` or `low` for background updates or general proximity features.
*   **Stream Hygiene:** Always cancel GPS streams in `dispose()` or when the app enters the background.
*   **Wakelock Protocol:** Use `wakelock_plus` sparingly. Ensure it is disabled immediately after tracking ends.

## 9. Advanced Map Rendering
*   **Marker Caching:** Pre-render and cache all `BitmapDescriptor` icons (Bus, Train, Taxi) at app startup. Never recreate them inside loops or build methods.
*   **Dynamic Markers:** For markers with real-time text (e.g., ETA labels), use `CustomPainter` to draw components to a canvas once and convert to a static image. Avoid wrapping complex widgets into markers.

## 10. Network Protocol Optimization
*   **Real-time Strategy:** Prefer **WebSockets** or **Server-Sent Events (SSE)** for live vehicle tracking to avoid the overhead of repeated HTTP polling.
*   **ETag Caching:** Implement ETag headers in `Dio` interceptors to prevent downloading large JSONs if the data has not changed on the server.

## 11. Offline-First Resilience
*   **Route Persistence:** Cache active `RouteEntity` data in local storage (Hive/Isar). Provide instant fallback to the cached path if the connection drops in tunnels or underground stations.

## 12. Navigation Stack Hygiene
*   **Avoid Stack Bloat:** Use `pushReplacement()` or GoRouter context-based navigation for circular flows (e.g. Dashboard <-> Details). Never allow the widget tree to grow deeper than 10-15 layers.
