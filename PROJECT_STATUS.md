# Project status — Static TV (formerly Karlı Ekran)
> Project: **Static TV (formerly Karlı Ekran)** · Repository: https://github.com/FenerHotspur/static-tv · Default branch: `main` · Docs written 2026-12-17 during the GitHub migration.

## Works
- v0.7 per README: 19 built-in channels + Plex channels after linking, preloading of neighbour channels, remote-control mapping

## Broken / unverified
- No tests
- Plex channels need the laptop Plex server on the same network

## Next
1. Move the Android wrapper to a normal Gradle project so CI can build it
2. Keep the web part testable in a browser

## Migration check (2026-12-17)
- Source copied from the owner's laptop into this repository (originals untouched).
- Secrets scan: keystores/keys/.env excluded by .gitignore; see AI_HANDOVER §9.
- Build/test during migration:
- not run (copy only)
