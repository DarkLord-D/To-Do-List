# To Do List — Rust + Tauri (v3)

Web UI lives in `dist/`, the Rust/Tauri shell in `src-tauri/`.

## What's new in v3
- Drag & drop reordering (grab the ⋮⋮ handle) in both Edit and View lists. The dragged task lifts and tilts, the others slide out of the way, and it works with mouse and touch.
- The focus button (◉) always opens View mode, even from the streak calendar or Settings.
- When a streak dies you get a 💀 on the streak button and on the calendar day it ended. On the next open a "Streak dead — but you can do it again!" popup appears with one **Yes** button.
- Smoother UI: screen transitions, animated task add/complete/drop, progress bar, streak bump, popup animations (respects "reduce motion").
- Build fixes: `frontendDist` now points at `dist/`, the invalid `apk` bundle target was removed, icons were added, and the Windows console window is hidden.

## Easiest way to get the APK and EXE (no installs needed)
1. Create a free GitHub account and a new repository, then upload this whole folder (including the hidden `.github` folder) to it.
2. Open the **Actions** tab, choose **Build APK and EXE**, and press **Run workflow**.
3. After about 10 to 15 minutes, open the finished run and download **windows-exe** (the installer) and **android-apk** from the Artifacts section.
4. On your phone, open the `.apk` and allow "install unknown apps" when asked. The APK is debug-signed, which is fine for personal use.

## Preview in a browser
`cd dist && python -m http.server 8000`

## Windows build on your own PC
Double-click `build-windows.bat`, or follow the steps below.

### Manual steps
1. Install Rust, Node.js, MS C++ Build Tools, WebView2, then `cargo install tauri-cli --version "^2"`.
2. From the project root: `cargo tauri build` (installer in `src-tauri/target/release/bundle/nsis/`).
3. Optional: `cargo tauri icon app-icon.png` regenerates all icon sizes.

## Android build
1. Install Android Studio (SDK + NDK), JDK, and Rust targets: `rustup target add aarch64-linux-android armv7-linux-androideabi`.
2. `cargo tauri icon app-icon.png`, then `cargo tauri android init`, then `cargo tauri android build --apk`.

Limits unchanged: alarm sound only rings while the app is open; data is kept in the WebView's localStorage.
