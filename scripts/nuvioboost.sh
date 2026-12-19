#!/usr/bin/env bash
# Recompile Nuvio in ART speed mode and verify the resulting compile state.
# Android resets compiled state after app updates, so re-run after each update.
# Usage: ./scripts/nuvioboost.sh [package-name] [tv-target]
set -euo pipefail

PKG="${1:-}"
TARGET="${2:-}"

ADB=(adb)
if [[ -n "${TARGET}" ]]; then
  ADB=(adb -s "${TARGET}")
fi

if [[ -z "${PKG}" ]]; then
  PKG="$("${ADB[@]}" shell pm list packages | tr -d '\r' | sed 's/^package://' | grep -i 'nuvio' | head -n 1 || true)"
fi

if [[ -z "${PKG}" ]]; then
  echo "Error: could not auto-detect Nuvio package. Pass it explicitly:" >&2
  echo "  ./scripts/nuvioboost.sh <package-name> [tv-target]" >&2
  exit 1
fi

echo "== Package: ${PKG} =="
echo "-- Before --"
"${ADB[@]}" shell dumpsys package "${PKG}" | grep -E 'versionName=|versionCode=|status=|compilerFilter=' | tr -d '\r' | head -n 10 || true
echo

echo "-- Compiling (speed mode) --"
"${ADB[@]}" shell cmd package compile -m speed -f "${PKG}" | tr -d '\r'
echo

echo "-- After (verification) --"
"${ADB[@]}" shell dumpsys package "${PKG}" | grep -E 'status=|compilerFilter=' | tr -d '\r' | head -n 10 || true
