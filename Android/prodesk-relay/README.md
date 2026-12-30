# ProDesk Relay (Android)

Native, matte-dark **Jetpack Compose** companion app (`com.vibecoding.prodeskrelay`) for [ProDesk Relay](../../Linux/ProDesk-Relay/README.md) (`http://192.168.2.66:8083`), styled to match `ANDROID-STYLE.md` with bundled **JetBrains Mono** and **Roboto** fonts.

- **Target devices:** `Redmi Note 13`, `Samsung Galaxy A56`, `Lenovo Idea Tab`
- **No hacks around Android 10+ background clipboard restrictions.** Uses:
  1. **Native Share Sheet (`ACTION_SEND`)** — share text, URLs, images, or any file from any app directly to a device (with sticky default target + optional auto-send).
  2. **Quick Settings Tile ("Send Clipboard")** — pull down shade → tap tile → opens a minimal focused translucent activity to grab clipboard and send to your default target immediately.
  3. **Foreground SSE Background Service (`dataSync`)** — pauses gracefully off Wi-Fi and backs off calmly during `prodesk`'s `22:00–06:00` quiet hours. Posts notifications with action buttons (**Copy**, **Open**, **Save**, **YT-DLP**, **Done**).

---

## Features
- **Inbox tab:** Unread drops for this device + optional `Any / Shared`, quick paste/send box, target device chips, file attachment picker, **Copy / Open / YT-DLP / Save / Done / Pin / Delete**.
- **Devices tab:** Live online/offline reachability dots, pending counts, and one-tap **Wake** (Wake-on-LAN) button (e.g., wake `hphouse` from bed).
- **Settings bottom sheet:** Server URL (`http://192.168.2.66:8083`), optional auth token, device name presets (`Redmi Note 13`, `Samsung Galaxy A56`, `Lenovo Idea Tab`), default send target, auto-send Share Sheet toggle, background SSE listener toggle, and adaptive theme (`System` / `Matte Dark` / `AMOLED` / `Light` + Material You dynamic color).

---

## Build & Verify

```bash
cd Android/prodesk-relay
./gradlew testDebugUnitTest assembleDebug assembleRelease lintDebug
```

Install the debug APK directly via `adb`:
```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

---

## Device Setup Tips
1. **Quick Settings Tile:** Pull down Quick Settings → **Edit** → drag **Send Clipboard** into your active tiles.
2. **Android 13/14 Notifications:** Accept the notification permission prompt on first launch so background inbox drops can alert you.
3. **Battery Optimization (Xiaomi HyperOS / Samsung OneUI):** If the background SSE listener gets killed when idle, set **ProDesk Relay → Battery → Unrestricted**.

---

## VibeStore Publishing Notes

To publish through `Android/vibestore` (`catalog.json`):
1. Build signed release APK (`assembleRelease` with `KEYSTORE_PATH`, `STORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`).
2. Copy/rename release APK to `prodesk-relay-android.apk` and upload to the GitHub `latest` release.
3. Compute SHA-256: `sha256sum prodesk-relay-android.apk`.
4. Add an entry to root `catalog.json`:
   ```json
   {
     "id": "prodesk-relay",
     "name": "ProDesk Relay",
     "platform": "android",
     "version": "1.0.0",
     "version_code": 1,
     "package_id": "com.vibecoding.prodeskrelay",
     "summary": "Headless LAN inbox, Share Sheet drop-box, Quick Settings clipboard tile, and Wake-on-LAN companion for ProDesk Relay.",
     "source_path": "Android/prodesk-relay",
     "asset_name": "prodesk-relay-android.apk",
     "download_url": "https://github.com/naveenchakravarthy312/Vibe-Coded/releases/latest/download/prodesk-relay-android.apk",
     "sha256": "<sha256>"
   }
   ```
