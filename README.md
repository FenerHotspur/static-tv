# Static TV (formerly Karlı Ekran)

Android TV app (v0.7) with endless retro TV channels: 1–15 archive.org themed channels, 16–19 Danish retro / YouTube channels, 20+ Plex channels from the owner's Plex server (films/series). CRT effect, wooden cabinet, guide, sleep timer, subtitles.

**Stack:** Single-page web app (index.html + hls.min.js + yt.html) wrapped in a small Android WebView app, built from smali with apktool (no Gradle project).

## Quick start
1. Install apktool + JDK.
2. Copy index.html, yt.html, hls.min.js into android-source/assets/.
3. `apktool b android-source -o StaticTV.apk`
4. Sign: `jarsigner -keystore <your karli.jks> StaticTV.apk karli` (keystore kept privately).

## Handover documentation
Start with **AI_HANDOVER.md**. Also: PROJECT_STATUS.md · ARCHITECTURE.md · BUILD_INSTRUCTIONS.md · TESTING.md · DEVELOPMENT_GUIDE.md · ROADMAP.md · CHANGELOG.md · CONTRIBUTING.md.

Licence: all rights reserved by the owner (FenerHotspur). Private repository.
