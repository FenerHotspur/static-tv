# AI_HANDOVER — Static TV (formerly Karlı Ekran)

> Project: **Static TV (formerly Karlı Ekran)** · Repository: https://github.com/FenerHotspur/static-tv · Default branch: `main` · Docs written 2026-12-17 during the GitHub migration.

This file is written for any AI assistant (ChatGPT, Gemini, Claude, …) or human developer taking over. It is self-contained: you do not need previous chat history.

## 1. What the project does
Android TV app (v0.7) with endless retro TV channels: 1–15 archive.org themed channels, 16–19 Danish retro / YouTube channels, 20+ Plex channels from the owner's Plex server (films/series). CRT effect, wooden cabinet, guide, sleep timer, subtitles.

## 2. Technology and architecture (short; details in ARCHITECTURE.md)
Single-page web app (index.html + hls.min.js + yt.html) wrapped in a small Android WebView app, built from smali with apktool (no Gradle project).

Repository layout:
- index.html — the whole app (channels, guide, Plex client, settings)
- yt.html — YouTube player page
- hls.min.js — HLS player (third-party, MIT)
- android-source/ — apktool project: AndroidManifest.xml, apktool.yml, smali/dk/sefblood/karliekran/*, res/, assets/ (copy of the web files)
- README.txt — install, channels, remote-control map

## 3. Current status
**Works (as recorded by the project files; re-verify before relying on it):**
- v0.7 per README: 19 built-in channels + Plex channels after linking, preloading of neighbour channels, remote-control mapping

**Does not work / known problems:**
- No tests
- Plex channels need the laptop Plex server on the same network

## 4. Install, build, run
1. Install apktool + JDK.
2. Copy index.html, yt.html, hls.min.js into android-source/assets/.
3. `apktool b android-source -o StaticTV.apk`
4. Sign: `jarsigner -keystore <your karli.jks> StaticTV.apk karli` (keystore kept privately).

## 5. Test
- Open index.html in Chrome to test the UI. CI: HTML/JS syntax check.

CI: `.github/workflows/ci.yml` (web).

## 6. Next tasks (in order)
1. Move the Android wrapper to a normal Gradle project so CI can build it
2. Keep the web part testable in a browser

## 7. Important decisions already taken
- Excludes the Plex library folders "08 Erotik" and "99 Kontrol et"

## 8. Do not change without understanding the dependencies
- Updates must be signed with the SAME keystore (karli.jks) or the TV refuses to update — the keystore and its password are NOT in this repo; keep them offline

## 9. What is NOT in this repository (and why)
- karli.jks (signing key), *.apk

## 10. History
No previous git history; one snapshot commit. NOTE: the original README contained the keystore password; it was removed from this repo (see SECURITY note in AI_HANDOVER).

## 11. Rules for whoever continues
- The owner (GitHub: FenerHotspur) makes product decisions; ask before purchases, publishing, deleting, or changing visibility.
- Work on a branch, open a pull request, describe what you tested. Never force-push the default branch.
- Never commit secrets: keystores, passwords, API keys, Plex tokens, `.env` files, `local.properties`.
- Keep this file, PROJECT_STATUS.md and CHANGELOG.md updated in the same pull request as the change.
- A successful command is not proof: re-read/re-run to verify, and write down what was not tested.
