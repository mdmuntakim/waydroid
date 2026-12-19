# Verification checklist

Run these after the setup tool finishes and Android has booted.

## Session

```bash
waydroid status
# Session: RUNNING
# Container: RUNNING
# Vendor type: MAINLINE
```

## Android version and translation

```bash
waydroid shell -- getprop ro.build.version.release      # 17
waydroid shell -- getprop ro.build.version.sdk          # 37
waydroid shell -- getprop ro.lineage.version            # 24.0-...
waydroid shell -- getprop ro.product.cpu.abilist        # x86_64,arm64-v8a,x86
waydroid shell -- getprop ro.dalvik.vm.native.bridge    # libndk_translation.so
```

## Google Play / multitouch features

```bash
waydroid shell -- pm list features | grep multitouch
# feature:android.hardware.touchscreen.multitouch
# feature:android.hardware.touchscreen.multitouch.distinct
```

The overlay file should exist in the active vendor overlay:

```bash
ls -l /var/lib/waydroid/overlay/vendor/etc/permissions/android.hardware.touchscreen.multitouch.xml
```

## Root/debug profile

```bash
sudo waydroid shell -- id                         # uid=0(root)
waydroid shell -- getprop ro.debuggable           # 1
waydroid shell -- getprop ro.adb.secure           # 0
waydroid shell -- getprop ro.build.tags           # test-keys
waydroid shell -- getprop init.svc.adb_root       # running
waydroid shell -- getprop init.svc.adbd           # running
```

## Host descriptor patch

The installed Waydroid host interfaces should reference
`id.waydro.waydroid.*`:

```bash
grep -h '^INTERFACE' /usr/lib/waydroid/tools/interfaces/*.py | sort -u
```

## Package integrity

```bash
sha256sum -c SHA256SUMS
```
