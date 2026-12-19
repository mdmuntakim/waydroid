# Third-party notices

`waydroid` is an unofficial packaging project. It is not affiliated with,
sponsored by, or endorsed by the Waydroid project, LineageOS, Google, or the
WayDroid-ATV maintainers.

## Android images

The release package bundles `system.img` and `vendor.img` from the community
WayDroid-ATV build:

- Project: <https://github.com/WayDroid-ATV/waydroid-builds>
- Build: `20261017` (LineageOS 24.0 / Android 17 / SDK 37, GAPPS, x86_64)

Those images are derived from LineageOS and Waydroid sources and include
Google applications (GAPPS). They remain subject to their respective upstream
licenses, notices, and terms of use:

- Waydroid: GPL-3.0 (see the Waydroid project)
- LineageOS: Apache-2.0 and other applicable open-source licenses
- Android Open Source Project: Apache-2.0
- Google Play services and Google apps: subject to Google's terms

By downloading the release package you are responsible for complying with the
terms that apply to those upstream components in your jurisdiction.

## Host integration

The host patch in `deb/scripts/fix-descriptors.sh` updates the Waydroid 1.6.x
Python interface constants installed on the local system; it does not
redistribute Waydroid source code.

## Trademarks

Android, Google Play, and related marks are trademarks of Google LLC.
LineageOS is a project of the LineageOS community. All other trademarks are
the property of their respective owners.
