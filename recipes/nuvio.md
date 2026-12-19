# Recipe: Nuvio Personal Assistant

Everything Muse uses to drive **Nuvio** quickly and reliably on Google TV / Android TV.

---

## 1. The Fast Lane: Deep Links

Remote-driving Nuvio's UI (open app → navigate to Search → type letter by letter → dismiss keyboard → pick result) works, but it is slow. Use Nuvio's registered deep-link scheme by default and fall back to UI driving only for actions a link cannot perform.

```bash
# Movie — live-verified on Sony BRAVIA X90J (tt1285016 = The Social Network)
adb shell am start -a android.intent.action.VIEW -d nuvio://detail/movie/<imdb_id>
```

**Verified receipt:** `"Play The Social Network on Nuvio"` went from chat message to playback in **~72 seconds** — most of which was Nuvio loading its stream list, not navigation.

### Field notes
- **Series link status:** `nuvio://detail/series/<imdb_id>` follows the same shape, but **has not been live-tested yet** — verify visually with a screenshot before assuming it lands on the right page.
- **`stremio://` scheme:** Opens Nuvio, but only to its **home screen** (not a title detail page).
- **Discovering more schemes:** After any Nuvio update, run:
  ```bash
  ./scripts/deep-link-scan.sh <nuvio-package> [tv-target]
  ```

---

## 2. Picking a Stream (Playback Field Notes)

- The stream list often leads with huge **4K remuxes (35–100 GB)**.
- On typical Google TV hardware, the sweet spot tested on the Sony was an **~11 GB 4K Web-DL**.
- The stock player can bounce off the largest remux containers. If you see Nuvio's **"Switch to MPV Player"** prompt, accept it or pick a smaller Web-DL stream.
- Always confirm playback started (foreground state + screenshot) before telling the user it's playing.

---

## 3. Watchlist, Resume & Next Episode

These flows use UI driving with screenshot verification between steps:
- **Add to watchlist:** Open the title via deep link (`nuvio://detail/movie/<imdb_id>`), confirm on the detail page, select the watchlist button, verify the state changed.
- **Resume watching:** Open Nuvio, handle the *"Continue watching?"* prompt, confirm playback resumed on the right episode.
- **Next episode:** Navigate the post-episode or episode menu, select the next episode, verify playback.

---

## 4. Digital Movie Releases (Muse Space → Watchlist)

How discovery connects directly to the TV:
1. A dedicated **Muse Space** tracks upcoming digital movie releases and release dates in one living list.
2. You browse the Space on your phone and **tick** the titles you want.
3. Muse picks up your ticked items and adds each one to your **Nuvio watchlist** on the TV (using deep links where possible).

---

## 5. Nuvioboost (Speed Compilation)

Recompiling Nuvio in ART `speed` mode makes it launch and run noticeably faster on TV hardware. **Android resets the compiled state whenever the app updates**, so re-apply Nuvioboost after every Nuvio update.

Use the included helper script:
```bash
./scripts/nuvioboost.sh [package-name] [tv-target]
```

Or run the commands directly:
```bash
# 1. Check current compile filter before boosting
adb shell dumpsys package <nuvio-package> | grep -E 'versionName=|status=|compilerFilter=' | head -n 10

# 2. Recompile in speed mode (takes a short while — let it finish)
adb shell cmd package compile -m speed -f <nuvio-package>

# 3. Verify the new compile filter is reported as speed (not assumed)
adb shell dumpsys package <nuvio-package> | grep -E 'status=|compilerFilter=' | head -n 10
```

> **Rule:** Never report "Nuvioboost done" without showing the verified post-compile status from `dumpsys package`.
