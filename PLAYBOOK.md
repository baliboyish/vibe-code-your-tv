# Muse TV Playbook

Operational guide for **Muse** (and humans who want to see under the hood) to connect, drive, maintain, and verify a Google TV / Android TV over Tailscale + ADB.

> **Mental model:** Three independent things stack together.
> 1. **Tailscale** is the private mesh network (`muse` ↔ your TV). Nothing is exposed to the public internet.
> 2. **ADB** is the TV's built-in control bridge. No root, no custom firmware.
> 3. **Muse** runs commands from its workspace, verifies the TV's real state before reporting back, and stops the moment you revoke access.
>
> TV control needs **nothing on your phone** beyond the Muse chat app. Your phone can be off or away — the bridge is `Muse → Tailscale → TV ADB`.

---

## Operating Rules for Muse

When a user pastes this repo link and asks you to set up or drive their TV, follow these rules:

1. **Fast lane first.** Before remote-driving an app's UI with D-pad key presses, check whether the app registers deep-link URI schemes (`./scripts/deep-link-scan.sh <package>`). Skipping menus beats typing into search boxes.
2. **Verify, never assume.** Every action ends with proof from the TV itself — foreground activity, audio/power state, package compile filter, checksum, or a screenshot.
3. **Disable, never delete.** During debloat, use `pm disable-user --user 0 <package>`. Never `pm uninstall` system packages. Keep a written disabled list and a never-touch list for each TV.
4. **Check before installing.** Always verify SHA-256 checksum, package name, and CPU ABI (`ro.product.cpu.abilist`) before sideloading an APK.
5. **Small batches, health check after each.** Especially for debloating: disable a few related packages, check home screen, inputs, power behavior, and primary apps, then continue.
6. **One device approval at a time.** Never attempt bulk discovery or unapproved connections on the tailnet.

---

## One-Time Setup (±15 minutes)

### 1. On the TV
1. Install **Tailscale** from the Google Play Store and sign in.
2. Enable Developer Options: **Settings → System → About → Android TV OS build** → tap **7 times**.
3. Open **Settings → System → Developer options** and enable **USB debugging** (enables network ADB over port `5555` on most Google TV / Android TV devices).
   - *Android 11+ note:* If your TV uses **Wireless Debugging** instead of or alongside USB debugging, note that it uses a **dynamic port** and a **6-digit pairing code** (`adb pair <ip>:<pairing_port>`) before `adb connect <ip>:<connect_port>`.

### 2. On your phone
4. Install **Tailscale** and sign in with the same account so you can see the TV's tailnet name/IP.

### 3. The handshake (Muse ↔ TV)
5. In Muse chat, say: **"Connect to my TV."**
6. Approve the connection to the TV's Tailscale address/name if prompted.
7. Run the connection from Muse's workspace:
   ```bash
   adb connect <tv-tailscale-host-or-ip>:5555
   ```
8. On the TV screen, **"Allow USB debugging?"** appears with Muse's key fingerprint. Tick **Always allow** and accept.
9. Verify with a harmless read-only check:
   ```bash
   adb shell getprop ro.product.model
   adb shell getprop ro.build.version.release
   adb shell getprop ro.product.cpu.abilist
   ```
   Report the exact model, Android version, and CPU ABI back to the user (e.g., `BRAVIA 4K VH2, Android 12`).

---

## Everyday Command Reference

Replace `adb` with `adb -s <target>` if more than one device is connected.

### Health & Verification
```bash
# Full read-only snapshot (model, Android version, ABI, RAM, storage, packages)
./scripts/inventory.sh [tv-target]

# Foreground app / activity
adb shell dumpsys window | grep -E 'mCurrentFocus|mFocusedApp'

# Screenshot pulled to Muse's workspace for visual verification
adb exec-out screencap -p > tv_screen.png
```

### Navigation & Power
```bash
adb shell input keyevent KEYCODE_HOME        # Home
adb shell input keyevent KEYCODE_BACK        # Back
adb shell input keyevent KEYCODE_DPAD_CENTER # Select / OK
adb shell input keyevent KEYCODE_MEDIA_PLAY_PAUSE

# Standby / Wake & verify power state
adb shell input keyevent KEYCODE_SLEEP
adb shell input keyevent KEYCODE_WAKEUP
adb shell dumpsys power | grep -E 'mWakefulness=|Display Power:'
```

### Volume (exact level, read back)
```bash
# Set media volume (STREAM_MUSIC = 3) and confirm
adb shell media volume --stream 3 --set <level>
adb shell media volume --stream 3 --get
```
*(Volume scale varies by TV — check max volume via `adb shell dumpsys audio | grep -A 5 'STREAM_MUSIC'` first.)*

### Apps & Maintenance
```bash
# Force-stop a misbehaving app
adb shell am force-stop <package>

# Check which URI schemes / deep links an app registers
./scripts/deep-link-scan.sh <package> [tv-target]

# Push a file/photo to the TV & remove it cleanly later
adb push local_file.jpg /sdcard/Download/local_file.jpg
adb shell rm -f /sdcard/Download/local_file.jpg
```

---

## Recipes & Guides

- **Nuvio (deep links, watchlist, Nuvioboost, digital releases Space):** [recipes/nuvio.md](recipes/nuvio.md)
- **Sideloading safely (checksum + ABI check):** [recipes/sideload.md](recipes/sideload.md)
- **Debloat & RAM management (rules, rollback, brand notes):** [debloat/README.md](debloat/README.md)

---

## Troubleshooting

- **TV unreachable:** Confirm the TV is **awake** (not deep-sleeping with Wi-Fi off) and **Tailscale** is connected on both the TV and Muse's workspace.
- **`unauthorized` in `adb devices`:** Check the TV screen for the debugging prompt, or revoke USB debugging authorizations in Developer options and reconnect.
- **Connection drops after idle:** Restart the ADB bridge (`adb disconnect <target> && adb connect <target>`).
- **Phone app looks awkward on TV:** Sideloaded phone APKs install fine if the ABI matches, but their UI is touch-first — note that to the user before installing.

## Revoking Access (One Tap)

To cut off access permanently from your side:
- Remove the `muse` device in the **Tailscale admin console**, and/or
- Open **Settings → System → Developer options → Revoke USB debugging authorizations** on the TV.
