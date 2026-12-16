# Architecture — Static TV (formerly Karlı Ekran)
> Project: **Static TV (formerly Karlı Ekran)** · Repository: https://github.com/FenerHotspur/static-tv · Default branch: `main` · Docs written 2026-12-17 during the GitHub migration.

## Stack
Single-page web app (index.html + hls.min.js + yt.html) wrapped in a small Android WebView app, built from smali with apktool (no Gradle project).

## Components / folders
- index.html — the whole app (channels, guide, Plex client, settings)
- yt.html — YouTube player page
- hls.min.js — HLS player (third-party, MIT)
- android-source/ — apktool project: AndroidManifest.xml, apktool.yml, smali/dk/sefblood/karliekran/*, res/, assets/ (copy of the web files)
- README.txt — install, channels, remote-control map

## Key decisions
- Excludes the Plex library folders "08 Erotik" and "99 Kontrol et"

## Sensitive areas
- Updates must be signed with the SAME keystore (karli.jks) or the TV refuses to update — the keystore and its password are NOT in this repo; keep them offline
