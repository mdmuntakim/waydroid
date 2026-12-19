#!/bin/bash
# Build the Waydroid Android 17 Debian package from installed images and the
# package sources in ./deb.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
DEB_SRC="$SRC_DIR/deb"
IMGDIR="${IMGDIR:-/etc/waydroid-extra/images}"
OUT="${OUT:-$SRC_DIR/waydroid-android17-debian13-amd64.deb}"
PKG=waydroid-android17-debian13-amd64

if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: run as root (sudo $0) so image files can be read" >&2
    exit 1
fi
for f in "$IMGDIR/system.img" "$IMGDIR/vendor.img"; do
    [ -f "$f" ] || { echo "ERROR: missing image $f" >&2; exit 1; }
done

OUT_DIR="$(dirname "$OUT")"
mkdir -p "$OUT_DIR"
STAGE=$(mktemp -d "$OUT_DIR/.waydroid-deb-stage.XXXXXX")
trap 'rm -rf "$STAGE"' EXIT
ROOT="$STAGE/root"

install -d "$ROOT/DEBIAN" \
    "$ROOT/usr/bin" \
    "$ROOT/usr/share/$PKG/images" \
    "$ROOT/usr/share/$PKG/overlay/vendor/etc/permissions" \
    "$ROOT/usr/share/$PKG/scripts" \
    "$ROOT/usr/share/doc/$PKG"

# Prefer hard links so staging uses no extra disk space; fall back to a copy
# when the output directory is on a different filesystem.
for img in system vendor; do
    if ln "$IMGDIR/$img.img" "$ROOT/usr/share/$PKG/images/$img.img" 2>/dev/null; then
        :
    else
        cp --reflink=auto "$IMGDIR/$img.img" "$ROOT/usr/share/$PKG/images/$img.img"
    fi
done
chmod 644 "$ROOT/usr/share/$PKG/images/"*.img

install -m 644 "$DEB_SRC/overlay/android.hardware.touchscreen.multitouch.xml" \
    "$ROOT/usr/share/$PKG/overlay/vendor/etc/permissions/android.hardware.touchscreen.multitouch.xml"
install -m 644 "$DEB_SRC/README.md" "$ROOT/usr/share/doc/$PKG/README.md"
install -m 755 "$DEB_SRC/scripts/install.sh" "$ROOT/usr/share/$PKG/scripts/install.sh"
install -m 755 "$DEB_SRC/scripts/fix-descriptors.sh" "$ROOT/usr/share/$PKG/scripts/fix-descriptors.sh"

# Convenience commands.
ln -s "../share/$PKG/scripts/install.sh" "$ROOT/usr/bin/waydroid-android17-debian13-amd64-setup"
ln -s "../share/$PKG/scripts/fix-descriptors.sh" "$ROOT/usr/bin/waydroid-android17-debian13-amd64-fix-descriptors"

INSTALLED_SIZE=$(du -sk "$ROOT/usr" | awk '{print $1}')
sed "s/@INSTALLED_SIZE@/$INSTALLED_SIZE/" "$DEB_SRC/control" > "$ROOT/DEBIAN/control"
install -m 755 "$DEB_SRC/postinst" "$ROOT/DEBIAN/postinst"
chmod 644 "$ROOT/DEBIAN/control"
chown -R root:root "$ROOT" "$STAGE"

rm -f "$OUT"
dpkg-deb --root-owner-group -Zzstd -z1 --threads-max=2 --build "$ROOT" "$OUT"
echo "Built: $OUT"
ls -lh "$OUT"
