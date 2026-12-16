STATIC TV - Android TV app (v0.7)
=================================
(formerly "Karli Ekran" - same app, it installs over older versions)

Install on Android TV:
1. Copy StaticTV.apk to a USB stick, or send it with the "Send Files to TV" app.
2. On the TV: Settings > Device Preferences > Security & restrictions >
   Unknown sources > allow the file manager you use.
3. Open the APK with a file manager and install.

Channels:
   1 Movie Club        6 Horror Night     11 Classic TV
   2 Cartoons          7 Sci-Fi Theater   12 Space Age TV
   3 Commercial Break  8 Western          13 Silent Era
   4 80s TV            9 Comedy           14 School Films
   5 90s TV           10 Film Noir        15 Music Videos
  16 Danish Retro TV  17 Danish Kids TV   18 Melodi Grand Prix
  19 Danske Reklamer  (YouTube channels, Android TV app only)
  20+ Plex channels (after linking Plex)

Plex channels (your own films and series):
  Menu > "Link Plex server" > on your phone go to plex.tv/link and type the code.
  Static TV then finds the Plex server on the laptop and adds channels 16+:
  one per language folder in E:\Film (Danish, English, Nordic, World Cinema,
  Documentaries), one per decade, and one per series in F:\TV.
  "08 Erotik" and "99 Kontrol et" are left out.
  Plex Media Server must be running and the TV on the same home network.
  If the laptop is off, those channels show "PLEX OFFLINE" and retry.
  Menu > "Plex: Nitro5" re-reads the library; "Unlink Plex" removes it.

Settings (Menu > Settings):
  Picture size (Fit / Fill screen / Stretch), CRT effect (Off / Light / Strong),
  screen corners, wooden TV cabinet, commercial breaks, clock on screen,
  channel logo, subtitles (Off / Dansk / English / TÃ¼rkÃ§e - Plex and YouTube;
  falls back to English), static noise sound, sound, sleep timer (30-120 min).
  The green button cycles the CRT effect.

Remote control:
  OK                     open the MENU (choose channel, guide, CRT, sound...)
  Menu / Settings / Play-Pause   also open the menu
  Up / Down              change channel (scroll in menu / guide when open)
  CH+ / CH-              change channel
  0 - 9                  type a channel number (e.g. 1 then 2 = channel 12)
  Last / Back-channel    previous channel
  Left / Right           volume
  Back                   close menu/guide, otherwise exit the app
  Red / Green / Yellow / Blue   guide / CRT effect / info / cabinet view

Preloading: while you watch, the next programme and the two neighbouring
channels load in the background, so switching to them is almost instant.

Rebuilding (keep these files):
  karli.jks  - the signing key. Updates MUST be signed with this same key.
               Password: (kept privately by the owner, not in git)   alias: karli
  android-source\  - manifest, apktool.yml, smali code, res files, assets\index.html
  Build: apktool b android-source -o StaticTV.apk
         jarsigner -keystore karli.jks StaticTV.apk karli

Files next to index.html: yt.html (YouTube player page) and hls.min.js
(player for Plex series) - keep them in the same folder.
