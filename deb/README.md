# waydroid-android17-debian13-amd64

Debian package carrying a complete **Waydroid Android 17** setup for x86_64
Debian hosts, with ARM64 app/game translation enabled.

## Included

- `images/system.img` — WayDroid-ATV `20261017`, LineageOS 24.0 / Android 17
  (SDK 37, GAPPS, x86_64), including `libndk_translation.so`.
- `images/vendor.img` — matching WayDroid-ATV vendor image.
- `overlay/.../android.hardware.touchscreen.multitouch.xml` — declares
  multitouch features so Google Play lists ARM64-only titles.
- `scripts/fix-descriptors.sh` — updates Waydroid 1.6.x host interface
  descriptors from `lineageos.waydroid.*` to `id.waydro.waydroid.*` for
  Android 17, keeping `*.waydroid-orig` backups.
- `scripts/install.sh` — the setup tool installed as
  `waydroid-android17-debian13-amd64-setup`: links the images into
  `/etc/waydroid-extra/images`, backs up existing images, prepares
  `/var/lib/waydroid/waydroid.cfg`, runs `waydroid init -f`, installs the
  multitouch overlay, and applies the host descriptor patch.

## Requirements

- Debian 13 (Trixie) x86_64 with Waydroid 1.6.3 and libgbinder >= 1.1.45.
- The `waydroid` package must be installed before running setup.

## Install

```bash
sudo apt install ./waydroid-android17-debian13-amd64.deb
sudo waydroid-android17-debian13-amd64-setup
```

Start Waydroid as your normal desktop user — **never with sudo**:

```bash
nohup waydroid session start >/dev/null 2>&1 &
waydroid show-full-ui
```

After switching images, if Google Play still shows outdated device
capabilities, clear its data once and sign in again:

```bash
sudo waydroid shell -- pm clear com.android.vending
```

## Verify

```bash
waydroid shell -- getprop ro.build.version.release       # 17
waydroid shell -- getprop ro.build.version.sdk           # 37
waydroid shell -- getprop ro.product.cpu.abilist         # x86_64,arm64-v8a,x86
waydroid shell -- getprop ro.dalvik.vm.native.bridge     # libndk_translation.so
waydroid shell -- pm list features | grep multitouch     # multitouch features
sudo waydroid shell -- id                                # uid=0(root)
waydroid shell -- getprop ro.debuggable                  # 1
waydroid shell -- getprop ro.adb.secure                  # 0
waydroid shell -- getprop ro.build.tags                  # test-keys
```

## Root access

No Magisk, SuperSU, or `su` binary is used. The setup tool writes a
debug/root profile into the `[properties]` section of
`/var/lib/waydroid/waydroid.cfg` before `waydroid init -f`:

- `ro.debuggable=1`
- `ro.adb.secure=0`
- `persist.sys.usb.config=adb`
- `ro.build.tags=test-keys` and `test-keys` for all build tag properties
- `adb_root` and `adbd` services running
- `sudo waydroid shell -- id` returns `uid=0(root)`

Waydroid's patched `adbd` reports `not available in Waydroid` for `adb root`
(the LineageOS 18.1 Waydroid image behaves the same way), so `adb shell`
remains `uid=2000(shell)`. Use `sudo waydroid shell -- <command>` for root.

## Upgrading

The setup tool keeps timestamped backups of replaced images
(`*.img.backup-YYYYMMDD-HHMMSS`) and of `waydroid.cfg` when it changes
(`waydroid.cfg.before-*.bak`). Android user data under `~/.local/share/waydroid`
is left in place.

## Remove

```bash
sudo apt remove waydroid-android17-debian13-amd64
```

Package files under `/usr/share` and the convenience commands are removed.
Images linked into `/etc/waydroid-extra/images` remain until removed manually.

## Project

Source, documentation, and releases:
<https://github.com/mdmuntakim/waydroid>
