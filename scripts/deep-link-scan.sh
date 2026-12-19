#!/usr/bin/env bash
# Inspect registered URI schemes and VIEW intent filters for an Android TV app.
# Fast lane first: check deep links before remote-driving an app's UI.
# Usage: ./scripts/deep-link-scan.sh <package-name> [tv-target]
set -euo pipefail

if [[ $# -lt 1 || -z "${1}" ]]; then
  echo "Usage: ./scripts/deep-link-scan.sh <package-name> [tv-target]" >&2
  exit 1
fi

PKG="${1}"
TARGET="${2:-}"

ADB=(adb)
if [[ -n "${TARGET}" ]]; then
  ADB=(adb -s "${TARGET}")
fi

echo "== Deep-link scan for: ${PKG} =="
"${ADB[@]}" shell dumpsys package "${PKG}" | tr -d '\r' | awk '
  /Schemes:/ { in_schemes=1 }
  in_schemes {
    print
    if (/^[[:space:]]*$/ || /^Non-Data Actions:/ || /^MIME Typed Actions:/ || /^Domain verification/) {
      in_schemes=0
    }
  }
' || true
echo

echo "== Activity Resolver VIEW / Scheme entries =="
"${ADB[@]}" shell dumpsys package "${PKG}" | tr -d '\r' | grep -E 'Scheme:|Authority:|Path:|Action: "android\.intent\.action\.VIEW"' | head -n 60 || true
