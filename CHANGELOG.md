# Changelog

All notable changes to this project are documented here.

## [20261017] — 2026-12-18

### Initial release

- Bundled WayDroid-ATV `20261017` Android 17 images:
  - `system.img` — LineageOS 24.0 / Android 17 / SDK 37, x86_64, GAPPS
  - `vendor.img` — matching vendor image
- ARM64 translation enabled through the image's `libndk_translation.so`.
- Added the multitouch feature declaration overlay so Google Play lists
  ARM64-only titles.
- Added A11-style debug/root profile: `ro.debuggable=1`, `ro.adb.secure=0`,
  `test-keys` build tags, running `adb_root`/`adbd` services, and root access
  through `sudo waydroid shell`.
- Added Debian 13 host integration for Waydroid 1.6.3:
  - Android 17 AIDL descriptor patch (`id.waydro.waydroid.*`)
  - offline image linking and initialization
  - timestamped backups for replaced images and config
- Added one-command setup tool: `waydroid-android17-debian13-amd64-setup`.
- Added documentation, verification checklist, and release packaging script.
