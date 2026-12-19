# Root access and debug profile

This build uses a debug/root profile modeled after the classic LineageOS 18.1
Waydroid image: **no Magisk, no SuperSU, and no `su` binary**.

## Properties

The setup tool writes these values into the `[properties]` section of
`/var/lib/waydroid/waydroid.cfg` before `waydroid init -f`. Waydroid then
generates `/var/lib/waydroid/waydroid_base.prop` with them:

```ini
[properties]
ro.debuggable = 1
ro.adb.secure = 0
persist.sys.usb.config = adb
ro.build.tags = test-keys
ro.system.build.tags = test-keys
ro.system_ext.build.tags = test-keys
ro.vendor.build.tags = test-keys
ro.product.build.tags = test-keys
ro.odm.build.tags = test-keys
ro.system_dlkm.build.tags = test-keys
ro.vendor_dlkm.build.tags = test-keys
ro.odm_dlkm.build.tags = test-keys
ro.build.description = lineage_waydroid_x86_64-userdebug 17 CP2A.260605.016 eng.supech test-keys
ro.build.display.id = lineage_waydroid_x86_64-userdebug 17 CP2A.260605.016 eng.supech test-keys
```

## Using root

The container shell runs as root from the host:

```bash
sudo waydroid shell -- id
# uid=0(root) gid=0(root) groups=0(root)

sudo waydroid shell -- <command>
```

## ADB behavior

- `adb connect 192.168.240.112:5555` works.
- `adb shell` runs as `uid=2000(shell)`.
- `adb root` responds with `not available in Waydroid`. This comes from
  Waydroid's patched `adbd`; the LineageOS 18.1 Waydroid image behaves the same
  way. Use `sudo waydroid shell` for root commands instead.

## Services

Both services are expected to be running:

```bash
waydroid shell -- getprop init.svc.adbd       # running
waydroid shell -- getprop init.svc.adb_root   # running
```

## Notes

- Do not edit `[properties]` manually unless you intend to replace these
  values; re-running the setup tool restores the profile and keeps a backup of
  `waydroid.cfg` when it changes.
- Some apps look for a `su` binary rather than debug properties. This profile
  intentionally matches the classic root model and does not install one.
