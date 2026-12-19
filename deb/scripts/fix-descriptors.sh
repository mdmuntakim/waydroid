#!/bin/bash
# Patch Waydroid 1.6.x host-side AIDL descriptors for Android 17 / LineageOS 24.
# Android 17's services.jar names Waydroid platform interfaces `id.waydro.waydroid.*`
# instead of `lineageos.waydroid.*`. Only the host interface constants are changed,
# with backups kept next to each file as *.waydroid-orig.
set -euo pipefail

DIR=/usr/lib/waydroid/tools/interfaces
if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: run as root (sudo $0)" >&2
    exit 1
fi
if [ ! -d "$DIR" ]; then
    echo "ERROR: $DIR not found; is the waydroid package installed?" >&2
    exit 1
fi

echo "Interfaces before:"
grep -h '^INTERFACE' "$DIR"/*.py | sort -u || true

for f in "$DIR"/*.py; do
    # Android 17 has no waydroid clipboard binder; leave IClipboard.py untouched.
    case "$f" in */IClipboard.py) continue ;; esac
    if grep -q 'lineageos\.waydroid\.' "$f"; then
        [ -e "$f.waydroid-orig" ] || cp -a "$f" "$f.waydroid-orig"
        sed -i 's/lineageos\.waydroid\./id.waydro.waydroid./g' "$f"
    fi
done

echo "Interfaces after:"
grep -h '^INTERFACE' "$DIR"/*.py | sort -u || true
