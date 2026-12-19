#!/bin/bash
# waydroid-android17-debian13-amd64-setup
# Install bundled Android 17 (LineageOS 24.0 / SDK 37) Waydroid images with
# working ARM64 libndk translation, plus the host patches needed on Debian 13.
set -euo pipefail

PKG=waydroid-android17-debian13-amd64
PKG_DIR="/usr/share/$PKG"
SRC_IMG="$PKG_DIR/images"
OVL_XML="$PKG_DIR/overlay/vendor/etc/permissions/android.hardware.touchscreen.multitouch.xml"
FIX_DESC="$PKG_DIR/scripts/fix-descriptors.sh"
WORK=/var/lib/waydroid
IMGDIR=/etc/waydroid-extra/images
CFG="$WORK/waydroid.cfg"
STAMP=$(date +%Y%m%d-%H%M%S)

if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: run as root (sudo $0)" >&2
    exit 1
fi
if ! command -v waydroid >/dev/null 2>&1; then
    echo "ERROR: waydroid is not installed. Install it first, e.g.:" >&2
    echo "  sudo apt install waydroid" >&2
    exit 1
fi
for f in "$SRC_IMG/system.img" "$SRC_IMG/vendor.img" "$OVL_XML" "$FIX_DESC"; do
    [ -e "$f" ] || { echo "ERROR: missing package file: $f" >&2; exit 1; }
done

echo "== stopping any running Waydroid session/container =="
TARGET_USER="${SUDO_USER:-}"
if [ -n "$TARGET_USER" ] && [ "$TARGET_USER" != "root" ] && id "$TARGET_USER" >/dev/null 2>&1; then
    su - "$TARGET_USER" -c 'waydroid session stop' >/dev/null 2>&1 || true
fi
waydroid container stop >/dev/null 2>&1 || true
sleep 2

echo "== installing Android 17 images into $IMGDIR =="
mkdir -p "$IMGDIR"
for f in system vendor; do
    dst="$IMGDIR/$f.img"
    src="$SRC_IMG/$f.img"
    if [ -e "$dst" ] && [ "$dst" -ef "$src" ]; then
        echo "  $f.img: already linked to package image"
        continue
    fi
    if [ -e "$dst" ]; then
        if cmp -s "$dst" "$src"; then
            echo "  $f.img: identical to bundled image; replacing with hard link"
            rm -f "$dst"
        else
            echo "  $f.img: backing up existing image -> $f.img.backup-$STAMP"
            mv "$dst" "$dst.backup-$STAMP"
        fi
    fi
    if ln "$src" "$dst" 2>/dev/null; then
        echo "  $f.img: linked from $src (no extra disk space)"
    else
        cp -a "$src" "$dst"
        echo "  $f.img: copied from $src"
    fi
done

echo "== preparing Waydroid config (arm64 translation + A11-style root props) =="
python3 - "$CFG" "$STAMP" <<'PY'
import configparser
import os
import shutil
import sys

path, stamp = sys.argv[1], sys.argv[2]
stale = {
    "ro.product.cpu.abilist", "ro.product.cpu.abilist32", "ro.product.cpu.abilist64",
    "ro.vendor.product.cpu.abilist", "ro.vendor.product.cpu.abilist32", "ro.vendor.product.cpu.abilist64",
    "ro.odm.product.cpu.abilist", "ro.odm.product.cpu.abilist32", "ro.odm.product.cpu.abilist64",
    "ro.system.product.cpu.abilist", "ro.system.product.cpu.abilist32", "ro.system.product.cpu.abilist64",
    "ro.dalvik.vm.native.bridge", "ro.enable.native.bridge.exec",
    "ro.vendor.enable.native.bridge.exec", "ro.vendor.enable.native.bridge.exec64",
    "ro.ndk_translation.version", "ro.dalvik.vm.isa.arm", "ro.dalvik.vm.isa.arm64",
}
# A11-style root/debug properties (no Magisk/su; root container shell + adb_root).
# Written to waydroid.cfg before `waydroid init -f`, which regenerates
# waydroid_base.prop from the [properties] section.
root_props = {
    "ro.debuggable": "1",
    "ro.adb.secure": "0",
    "persist.sys.usb.config": "adb",
    "ro.build.tags": "test-keys",
    "ro.system.build.tags": "test-keys",
    "ro.system_ext.build.tags": "test-keys",
    "ro.vendor.build.tags": "test-keys",
    "ro.product.build.tags": "test-keys",
    "ro.odm.build.tags": "test-keys",
    "ro.system_dlkm.build.tags": "test-keys",
    "ro.vendor_dlkm.build.tags": "test-keys",
    "ro.odm_dlkm.build.tags": "test-keys",
    "ro.build.description": "lineage_waydroid_x86_64-userdebug 17 CP2A.260605.016 eng.supech test-keys",
    "ro.build.display.id": "lineage_waydroid_x86_64-userdebug 17 CP2A.260605.016 eng.supech test-keys",
}
existed = os.path.isfile(path)
cfg = configparser.ConfigParser()
cfg.optionxform = str
if existed:
    cfg.read(path)
if "properties" not in cfg:
    cfg.add_section("properties")
props = cfg["properties"]
removed = []
for key in list(props.keys()):
    if key in stale:
        removed.append(key)
        del props[key]
changed = []
for key, value in root_props.items():
    if props.get(key) != value:
        changed.append(key)
        props[key] = value
if removed or changed or not existed:
    if existed:
        backup = f"{path}.before-{stamp}.bak"
        shutil.copy2(path, backup)
        print("  backed up config to", backup)
    with open(path, "w") as fh:
        cfg.write(fh)
if removed:
    print("  removed stale overrides:", ", ".join(sorted(removed)))
if changed:
    print("  set A11-style root/debug properties:", ", ".join(sorted(changed)))
if not existed:
    print("  created config with A11-style root/debug properties:", path)
if not (removed or changed or not existed):
    print("  config already has ARM64-compatible and A11-style root properties")
PY

echo "== re-initializing Waydroid offline with bundled images =="
waydroid init -f -i "$IMGDIR"

echo "== adding multitouch feature declaration (Play Store compatibility) =="
for d in "$WORK/overlay" "$WORK/overlay_rw"; do
    mkdir -p "$d/vendor/etc/permissions"
    install -m 644 "$OVL_XML" "$d/vendor/etc/permissions/android.hardware.touchscreen.multitouch.xml"
done
echo "  installed android.hardware.touchscreen.multitouch.xml overlay"

echo "== patching Waydroid host interface descriptors for Android 17 =="
bash "$FIX_DESC"

echo
echo "Setup complete."
echo "Start Waydroid as your normal desktop user (never with sudo):"
echo "  nohup waydroid session start >/dev/null 2>&1 &"
echo "  waydroid show-full-ui"
echo
echo "If upgrading an existing install and Play Store still hides ARM-only games:"
echo "  sudo waydroid shell -- pm clear com.android.vending"
echo "  # then reopen Play Store and sign in again"
