# To Do List — final source project

A responsive Tauri 2 + Rust desktop/mobile shell with a local HTML/CSS/JavaScript interface.

## Included in this final source
- Edit and View/Focus modes, with mode persistence.
- Touch-friendly drag handle for reordering tasks. The task lifts/scales while dragging and shows a drop target.
- The Focus button opens View mode from the streak calendar and closes Edit-mode settings.
- Streak calendar with completed (fire) and grace (ice) days.
- When the streak expires after the grace day and a second missed day, the next app launch shows a skull popup with one **Yes** button.
- Smooth button, card, and drag transitions; responsive layout; theme settings.
- Local task persistence in browser storage.
- Reminder sound while the app is open. Background alarms after the app is closed/phone is locked are not implemented; that needs native alarm scheduling and platform permissions.

## Build requirements
You need Rust/Cargo, the Tauri 2 prerequisites for your operating system, and (for Android) Android Studio SDK/NDK plus the Tauri Android target setup. Windows EXE/installer builds must be run on Windows; APK builds need the Android toolchain.

From this folder, after installing the prerequisites:

```sh
cargo install tauri-cli --version '^2'
cargo tauri build
```

For Android, initialize the Android target using the Tauri 2 Android setup instructions, then build with the Android target configured by Tauri CLI. A Windows installer/EXE must be built on a Windows machine.

This archive contains source code, not precompiled APK or EXE binaries.
