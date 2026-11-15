# Vibe-Code Your TV

Connect Muse to your Google TV / Android TV — and the TV becomes
something you operate by conversation, from your phone, from anywhere.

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
  title; the agent takes the fast lane by default, opening the
  title's page directly inside Nuvio. Screen-by-screen driving is
  only the fallback, for tasks a link cannot do. The links are
  registered by the app itself — nothing to install or maintain.
- **Resume & next episode** — back to the exact episode, mid-scene;
  the next episode rolls when one ends.
- **Nuvioboost** — after each Nuvio update, Muse recompiles the app
  in speed mode on the TV, so it launches and runs faster.
  An update resets the compile, so the boost is re-applied after
  every update. The improvement is verified on the device,
  not assumed.

### Digital movie releases
- A dedicated Space tracks upcoming **digital movie releases** —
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

### Debloat & RAM management
- A new TV ships with dozens of packages you never asked for —
  promo apps, duplicate stores, trackers — eating RAM.
- Muse inventories every package, then disables (never deletes)
  the bloat in small batches, checking TV health after each one.
  Everything is reversible. The freed RAM goes to your apps
  and your movies.

### Any app, at your fingers
- Play media by name in any app, exact volume, navigation,
  force-stop a misbehaving app, power on/off — all from chat,
  all confirmed by the TV's own state and screenshots.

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
3. **Muse drives** — your chat message becomes actions on the TV,
   and every result is verified before it is reported.

Setup is one handshake: enable developer mode and USB debugging
on the TV, then accept Muse's key once, on the TV screen.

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

---

**Too confused?**
Just paste this GitHub link to your Muse — Muse will get it done, step by step.
