# Recipe: Sideload with a Safety Net

Installing apps that aren't on the Play Store — verified **before** and **after** they touch the TV.

---

## Checklist (Do Every Step)

1. **Official source only.** Pull APKs from the project's official GitHub release or official distribution page.
2. **Verify the checksum.** Compare the downloaded APK's SHA-256 against the published hash:
   ```bash
   sha256sum app.apk
   ```
3. **Check the TV's CPU architecture first.** Many Android TVs are 32-bit (`armeabi-v7a`) even on newer sets; installing an `arm64-v8a`-only phone build will bounce.
   ```bash
   adb shell getprop ro.product.cpu.abilist
   ```
4. **Inspect the APK package name, version, and native libs** (if `aapt` / `unzip` is available):
   ```bash
   unzip -l app.apk | grep '^.*lib/' | head -n 20
   ```
5. **Install and confirm on-device:**
   ```bash
   adb install -r app.apk
   adb shell dumpsys package <package-name> | grep -E 'versionName=|versionCode=' | head -n 5
   ```
6. **Launch & verify visually.** Open the app and take a screenshot (`adb exec-out screencap -p > tv_screen.png`) to confirm it renders cleanly for a TV screen (not stuck in a portrait phone layout).
7. **Clean up** the temporary APK from Muse's workspace after confirming the install.

---

## Notes
- Some phone apps install cleanly on Google TV but ship a touch-only phone UI — mention that tradeoff honestly when recommending or installing one.
- Keep the downloaded version number and checksum in the chat reply as the install receipt.
