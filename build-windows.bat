@echo off
REM Double-click to build the Windows installer (needs Rust + MS C++ Build Tools + Node installed)
cd /d "%~dp0"
call npx --yes @tauri-apps/cli@2 icon app-icon.png
call npx --yes @tauri-apps/cli@2 build --bundles nsis
echo.
echo Done. Your installer is in src-tauri\target\release\bundle\nsis\
pause
