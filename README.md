# Vibe-Code Your TV

Connect **Muse** to your Google TV / Android TV — and the TV becomes
something you operate by conversation, from your phone, from anywhere.

> **New here?** Start with the short overview below, or jump straight to the
> step-by-step **[Muse TV Playbook](PLAYBOOK.md)**, **[Nuvio recipe](recipes/nuvio.md)**,
> **[Sideload checklist](recipes/sideload.md)**, **[Debloat guide](debloat/README.md)**,
> and **[helper scripts](scripts/)**.

## The benefit

A TV normally waits for a remote. Connected to Muse, it takes
instructions: you say what should happen, Muse does it on the TV,
verifies the result, and reports back. Your taste and decisions,
Muse's hands — on every screen in the house.

## What it does

Everything below works the same way: **you just chat in the Muse
app on your phone.** No remote in your hand, no extra apps to open,
no sitting in front of the TV. One chat message is the whole
interface.

### Nuvio personal assistant
- **Watchlist management** — name a movie or series in chat, from
  anywhere, and it lands in your Nuvio watchlist on the TV.
- **Play by name** — Muse opens the exact title and starts it,
  using Nuvio's deep links to skip menus and searching entirely.
- **Deep links, automatic** — you never ask for one. You name the
  title; Muse takes the fast lane by default (`nuvio://detail/movie/<imdb_id>`),
  opening the title's page directly inside Nuvio. Screen-by-screen driving is
  only the fallback, for tasks a link cannot do.
- **Resume & next episode** — back to the exact episode, mid-scene;
  the next episode rolls when one ends.
- **Nuvioboost** — after each Nuvio update, Muse recompiles the app
  in speed mode on the TV, so it launches and runs faster.
  An update resets the compile, so the boost is re-applied after
  every update. The improvement is verified on the device,
  not assumed.

→ Full commands & field notes: [recipes/nuvio.md](recipes/nuvio.md)

### Digital movie releases
- A dedicated **Muse Space** tracks upcoming **digital movie releases** —
  what comes out, and when, in one living list.
- You browse it on your phone and **tick the titles you want**.
- Muse picks up your ticks and adds those titles to your
  **Nuvio watchlist** on the TV.
- Discovery and the TV are connected: see it, tick it, and it is
  waiting for you on the big screen.

### Sideload
- Install apps that are not on the Play Store — downloaded from the
  official source, checksum-verified, checked for the right package
  and processor architecture before installing, confirmed on the TV
  after.

→ Checklist: [recipes/sideload.md](recipes/sideload.md)

### Debloat & RAM management
- A new TV ships with dozens of packages you never asked for —
  promo apps, duplicate stores, trackers — eating RAM.
- Muse inventories every package, then disables (never deletes)
  the bloat in small batches, checking TV health after each one.
  Everything is reversible with one command. The freed RAM goes to
  your apps and your movies.

→ Rules, rollback & Sony/TCL field notes: [debloat/README.md](debloat/README.md)

### Any app, at your fingers
- Play media by name in any app, exact volume, navigation,
  force-stop a misbehaving app, power on/off — all from chat,
  all confirmed by the TV's own state and screenshots.

## Try saying…

| Prompt in Muse chat | What Muse does |
| --- | --- |
| *"Connect to my TV."* | Connects over Tailscale + ADB, verifies model & Android version |
| *"Play The Social Network on Nuvio."* | Jumps straight in via deep link, picks a good stream, verifies playback |
| *"Add Dune to my Nuvio watchlist."* | Opens the title directly and saves it to your watchlist |
| *"Boost Nuvio."* | Runs `nuvioboost.sh`, verifies the new `speed` compile state |
| *"Check what's eating RAM on the TV."* | Runs `inventory.sh` and reports memory, storage, and package counts |
| *"Set TV volume to 10 and turn it off later."* | Sets exact audio level and confirms standby state |

## Requirements

- Android phone with the Muse app
- Google TV / Android TV
- Tailscale account (free tier is enough)
- ±15 minutes of one-time setup

## How it works

1. **Tailscale is the road** — a private mesh network. Your devices
   reach each other by name, from anywhere; nothing is exposed
   to the public internet.
2. **ADB is the steering wheel** — the TV's built-in control protocol.
   An authorized connection can press keys, open apps, install
   packages, read state, and take screenshots.
3. **Muse drives** — your chat message becomes actions on the TV from
   Muse's workspace, and every result is verified before it is reported.

Setup is one handshake: enable developer mode and USB debugging
on the TV, then accept Muse's key once, on the TV screen.
(No phone setup or Termux is needed for TV control.)

## Safe to leave on

The connection is designed to stay on — Tailscale, Muse, and TV,
always connected:

- The network is private. The TV's control port is never
  reachable from the open internet.
- Access is key-based only. No passwords, nothing shared in chat.
- You approved each device yourself, one at a time.
- Leaving it on costs nothing and exposes nothing — and revoking
  is one tap whenever you want: remove the device in Tailscale,
  or clear the TV's debugging authorizations.

## Repo map

```text
vibe-code-your-tv/
├── README.md              # Overview (you are here)
├── PLAYBOOK.md            # Step-by-step operating guide for Muse
├── recipes/
│   ├── nuvio.md           # Deep links, stream notes, Space flow, Nuvioboost
│   └── sideload.md        # Checksum + ABI verification checklist
├── debloat/
│   └── README.md          # 4 rules, instant rollback, Sony/TCL notes, log template
└── scripts/
    ├── inventory.sh       # Read-only TV snapshot (RAM, storage, packages)
    ├── nuvioboost.sh      # Speed-compile Nuvio & verify compile filter
    └── deep-link-scan.sh  # Inspect any app's registered URI schemes
```

---

**Too confused?**
Just paste this GitHub link to your Muse — Muse will read `PLAYBOOK.md` and get it done, step by step.
