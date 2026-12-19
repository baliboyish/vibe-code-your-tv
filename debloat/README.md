# Debloat & RAM Management

A new Google TV / Android TV ships with dozens of preinstalled packages — promo stubs, duplicate stores, demo/retail modes, and trackers (e.g. Samba TV) — competing for limited RAM (often 2 GB).

---

## The 4 Rules

1. **Full inventory first.** Run [`../scripts/inventory.sh`](../scripts/inventory.sh) and classify every package as **system-critical**, **useful**, or **bloat**. Touch nothing during recon.
2. **Disable, never delete.**
   ```bash
   adb shell pm disable-user --user 0 <package>
   ```
   Disabled packages stop running, stop phoning home, and disappear from the launcher — while remaining fully reversible.
3. **Keep a never-touch list, in writing.** TV input handling, Settings, system services, display/panel packages, and manufacturer sync/power frameworks are **load-bearing**. Leave them alone regardless of what they look like.
4. **Batch, verify, report.** Disable in small thematic batches. After each batch, verify:
   - Home screen loads cleanly
   - TV inputs & HDMI switching work
   - Power off / wake behavior is normal
   - Primary apps (e.g. Nuvio, Tailscale) still work
   Send the user the exact list of disabled packages as a receipt.

---

## Instant Rollback

Any disabled package comes back in one command:
```bash
adb shell pm enable <package>
```

---

## Field Notes & Receipts

- **Sony BRAVIA X90J (Android 12):** Running with **54 packages disabled** — duplicate launcher components, unneeded YouTube TV/Music front-ends, Netflix/Prime/Apple promo stubs, retail/demo modes, Samba TV tracker, Play Games, TalkBack, and Sony promo services.
- **TCL Google TV — Rule #1 scar tissue:** One package looked exactly like bloat and turned out to control the TV's **power behavior**. Re-enabling it restored normal power behavior immediately. **Always test standby/wake after each batch.**

---

## Device Log Template (for Muse to maintain per TV)

When debloating a new TV, record a log with these sections so future updates or factory resets are painless:

```markdown
# <TV Model> — Debloat Log
- Android version: <version>
- CPU ABI: <abilist>
- Date: <YYYY-MM-DD>

## Disabled packages
- `<package>` — <why it was disabled>

## Never-touch list (verified load-bearing)
- `<package>` — <what broke or what it handles>
```
