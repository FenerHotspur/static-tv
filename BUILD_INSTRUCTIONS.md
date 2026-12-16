# Build instructions — Static TV (formerly Karlı Ekran)
> Project: **Static TV (formerly Karlı Ekran)** · Repository: https://github.com/FenerHotspur/static-tv · Default branch: `main` · Docs written 2026-12-17 during the GitHub migration.

1. Install apktool + JDK.
2. Copy index.html, yt.html, hls.min.js into android-source/assets/.
3. `apktool b android-source -o StaticTV.apk`
4. Sign: `jarsigner -keystore <your karli.jks> StaticTV.apk karli` (keystore kept privately).

## Not in the repo (install or restore separately)
- karli.jks (signing key), *.apk
