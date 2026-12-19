#!/usr/bin/env bash
# Read-only Google TV / Android TV inventory snapshot for Muse.
# Usage: ./scripts/inventory.sh [tv-target]
set -euo pipefail

ADB=(adb)
if [[ $# -ge 1 && -n "${1}" ]]; then
  ADB=(adb -s "${1}")
fi

echo "== Device =="
echo "Model:        $("${ADB[@]}" shell getprop ro.product.model | tr -d '\r')"
echo "Manufacturer: $("${ADB[@]}" shell getprop ro.product.manufacturer | tr -d '\r')"
echo "Android:      $("${ADB[@]}" shell getprop ro.build.version.release | tr -d '\r')"
echo "SDK:          $("${ADB[@]}" shell getprop ro.build.version.sdk | tr -d '\r')"
echo "CPU ABI:      $("${ADB[@]}" shell getprop ro.product.cpu.abilist | tr -d '\r')"
echo

echo "== Power =="
"${ADB[@]}" shell dumpsys power | grep -E 'mWakefulness=|Display Power:' | tr -d '\r' || true
echo

echo "== Memory =="
"${ADB[@]}" shell grep -E 'MemTotal|MemFree|MemAvailable|SwapTotal|SwapFree' /proc/meminfo | tr -d '\r' || true
echo

echo "== Storage (/data) =="
"${ADB[@]}" shell df -h /data | tr -d '\r' || true
echo

echo "== Package Counts =="
enabled_count="$("${ADB[@]}" shell pm list packages -e | tr -d '\r' | wc -l | tr -d ' ')"
disabled_count="$("${ADB[@]}" shell pm list packages -d | tr -d '\r' | wc -l | tr -d ' ')"
third_party_count="$("${ADB[@]}" shell pm list packages -3 | tr -d '\r' | wc -l | tr -d ' ')"
echo "Enabled:     ${enabled_count}"
echo "Disabled:    ${disabled_count}"
echo "Third-party: ${third_party_count}"
echo

echo "== Disabled Packages =="
"${ADB[@]}" shell pm list packages -d | tr -d '\r' | sed 's/^package://' | sort || true
echo

echo "== Third-Party Packages =="
"${ADB[@]}" shell pm list packages -3 | tr -d '\r' | sed 's/^package://' | sort || true
