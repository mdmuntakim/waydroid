# Waydroid Android 17 for Debian 13

**A ready-to-install Waydroid image package with Android 17 (LineageOS 24.0 / SDK 37), ARM64 app & game translation, Google Play, and a streamlined debug/root profile.**

## Quick access
[![GitHub Release](https://img.shields.io/github/release/mdmuntakim/waydroid.svg)](https://github.com/mdmuntakim/waydroid/releases/latest)
[![GitHub Stars](https://img.shields.io/github/stars/mdmuntakim/waydroid.svg?color=EA54A6)](https://github.com/mdmuntakim/waydroid/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/mdmuntakim/waydroid.svg?color=006EB3)](https://github.com/mdmuntakim/waydroid/network/members)
[![GitHub Issues](https://img.shields.io/github/issues/mdmuntakim/waydroid.svg)](https://github.com/mdmuntakim/waydroid/issues)
[![GitHub Total Downloads](https://img.shields.io/github/downloads/mdmuntakim/waydroid/total.svg?color=3ddc84)](https://github.com/mdmuntakim/waydroid/releases)

**[Project page](https://mdmuntakim.github.io/waydroid/) · [Download](https://github.com/mdmuntakim/waydroid/releases/latest) · [Discussions](https://github.com/mdmuntakim/waydroid/discussions) · [Install guide](docs/INSTALL.md)**

> [!NOTE]
> This is an **unofficial community packaging project**, not affiliated with the Waydroid project, LineageOS, or Google. The bundled Android images come from the community WayDroid-ATV build — see [Third-party notices](THIRD_PARTY_NOTICES.md).

## Quick start (one‑command)
```bash
echo 'deb [trusted=yes] https://github.com/mdmuntakim/waydroid/releases/latest/download/ ./' | sudo tee /etc/apt/sources.list.d/waydroid-android17.list
sudo apt update
sudo apt install waydroid-android17
sudo waydroid-android17-setup
```

Start Waydroid as your **normal desktop user** — never with `sudo`:
```bash
nohup waydroid session start >/dev/null 2>&1 &
waydroid show-full-ui
```

### Share this repo (one click)
- **Twitter**: `https://twitter.com/intent/tweet?text=Waydroid%20Android%2017%20for%20Debian%2013%20%F0%9F%9A%80%20ARM64%20translation%2C%20Google%20Play%20one%E2%80%91command%20setup.%20%E2%9C%93%20https%3A%2F%2Fgithub.com%2Fmdmuntakim%2Fwaydroid%20#Waydroid #Debian13 #Android17 #ARM64`
- **Reddit**: `https://reddit.com/submit?url=https%3A%2F%2Fgithub.com%2Fmdmuntakim%2Fwaydroid&title=Waydroid%20Android%2017%20for%20Debian%2013`
- **Hacker News**: `https://news.ycombinator.com/submitlink?u=https%3A%2F%2Fgithub.com%2Fmdmuntakim%2Fwaydroid&t=Waydroid%20Android%2017%20for%20Debian%2013`

Full share texts and submission URLs are in [SHARE.md](SHARE.md).
```

## Quick access
[![GitHub Release](https://img.shields.io/github/release/mdmuntakim/waydroid.svg)](https://github.com/mdmuntakim/waydroid/releases/latest)
[![GitHub Stars](https://img.shields.io/github/stars/mdmuntakim/waydroid.svg?color=EA54A6)](https://github.com/mdmuntakim/waydroid/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/mdmuntakim/waydroid.svg?color=006EB3)](https://github.com/mdmuntakim/waydroid/network/members)
[![GitHub Issues](https://img.shields.io/github/issues/mdmuntakim/waydroid.svg)](https://github.com/mdmuntakim/waydroid/issues)

**Quick start** (one‑command):
```bash
echo 'deb [trusted=yes] https://github.com/mdmuntakim/waydroid/releases/latest/download/ ./' | sudo tee /etc/apt/sources.list.d/waydroid-android17.list
sudo apt update
sudo apt install waydroid-android17
sudo waydroid-android17-setup
```

Start Waydroid as your **normal desktop user** — never with `sudo`:
```bash
nohup waydroid session start >/dev/null 2>&1 &
waydroid show-full-ui
```

[![Latest release](https://img.shields.io/github/v/release/mdmuntakim/waydroid?style=for-the-badge&logo=github)](https://github.com/mdmuntakim/waydroid/releases/latest)
[![Stars](https://img.shields.io/github/stars/mdmuntakim/waydroid?style=for-the-badge&logo=github)](https://github.com/mdmuntakim/waydroid/stargazers)
[![CI](https://img.shields.io/github/actions/workflow/status/mdmuntakim/waydroid/ci.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/mdmuntakim/waydroid/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT-3ddc84?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Debian%2013%20x86__64-a81d33?style=for-the-badge&logo=debian&logoColor=white)](docs/INSTALL.md)
[![Android](https://img.shields.io/badge/Android-17%20%C2%B7%20SDK%2037-3ddc84?style=for-the-badge&logo=android&logoColor=white)](docs/VERIFY.md)

**[Project page](https://mdmuntakim.github.io/waydroid/) · [Download](https://github.com/mdmuntakim/waydroid/releases/latest) · [Discussions](https://github.com/mdmuntakim/waydroid/discussions) · [Install guide](docs/INSTALL.md)**

> [!NOTE]
> This is an **unofficial community packaging project**, not affiliated with the Waydroid project, LineageOS, or Google. The bundled Android images come from the community WayDroid-ATV build — see [Third-party notices](THIRD_PARTY_NOTICES.md).

---

## Overview

Waydroid Android 17 brings a complete LineageOS 24.0 system image to Debian 13 with the pieces needed for a desktop Android experience on x86_64:

- **Android 17 / LineageOS 24.0 / SDK 37** with Google Play services included.
- **ARM64 translation** via the image's own `libndk_translation.so`, so ARM64-only apps and games install and run.
- **Google Play ready** with the multitouch feature overlay applied, so ARM64-only titles are visible in the store.
- **Debug/root profile** modeled after the classic LineageOS 18.1 Waydroid image: `ro.debuggable=1`, `ro.adb.secure=0`, `test-keys` build tags, `adb_root`, and a root container shell via `sudo waydroid shell`.
- **One-command setup** that links the bundled images, prepares `waydroid.cfg`, initializes Waydroid offline, and installs the overlay.
- **Debian 13 host integration** for Waydroid 1.6.3 and libgbinder 1.1.45+.

## Screenshots

<p align="center">
  <img src="assets/app-drawer.webp" alt="App drawer showing installed apps including Play Store, Settings, Files, Gallery and Termux" width="900">
</p>

| Settings | Display |
| --- | --- |
| ![Network and internet settings](assets/settings.webp) | ![Display settings](assets/display.webp) |
| **Sound & vibration** | **Storage** |
| ![Sound and vibration settings](assets/sound.webp) | ![Storage settings](assets/storage.webp) |
| **All apps** | **About phone** |
| ![All apps list](assets/apps.webp) | ![About phone showing Android 17 and LineageOS 24.0 on Waydroid](assets/about.webp) |

<p align="center">
  <img src="assets/quick-settings.webp" alt="Quick settings control center with Wi-Fi, Bluetooth, Cast, brightness and system tiles" width="460">
</p>

## Quick start

### Requirements

- Debian 13 (Trixie) **x86_64**
- Waydroid **1.6.3** and `libgbinder >= 1.1.45`
- A Wayland desktop session (KDE Plasma, GNOME, etc.)

### Install

**Option A — APT repository (recommended):**

```bash
echo 'deb [trusted=yes] https://github.com/mdmuntakim/waydroid/releases/latest/download/ ./' \
  | sudo tee /etc/apt/sources.list.d/waydroid-android17.list

sudo apt update
sudo apt install waydroid-android17
sudo waydroid-android17-setup
```

**Option B — download the `.deb` directly:**

```bash
wget https://github.com/mdmuntakim/waydroid/releases/latest/download/waydroid-android17-debian13-amd64.deb
wget https://github.com/mdmuntakim/waydroid/releases/latest/download/SHA256SUMS
sha256sum -c SHA256SUMS

sudo apt install ./waydroid-android17-debian13-amd64.deb
sudo waydroid-android17-setup
```

Start Waydroid as your **normal desktop user** — never with `sudo`:

```bash
nohup waydroid session start >/dev/null 2>&1 &
waydroid show-full-ui
```

That's it. The setup tool handles image linking, configuration, offline initialization, and the overlay in one pass.

Full instructions, upgrade notes, and removal steps are in [docs/INSTALL.md](docs/INSTALL.md).

## Verify

```bash
waydroid shell -- getprop ro.build.version.release    # 17
waydroid shell -- getprop ro.build.version.sdk        # 37
waydroid shell -- getprop ro.product.cpu.abilist      # x86_64,arm64-v8a,x86
waydroid shell -- getprop ro.dalvik.vm.native.bridge  # libndk_translation.so
waydroid shell -- pm list features | grep multitouch  # multitouch features present
sudo waydroid shell -- id                             # uid=0(root)
waydroid shell -- getprop ro.debuggable               # 1
waydroid shell -- getprop ro.build.tags               # test-keys
```

More checks in [docs/VERIFY.md](docs/VERIFY.md).

## Root access

This build uses a **debug/root profile without Magisk or `su`**:

- `ro.debuggable=1`
- `ro.adb.secure=0`
- `ro.build.tags=test-keys` and `test-keys` across build tag properties
- `init.svc.adb_root=running`
- `init.svc.adbd=running`

Use a root shell from the host with:

```bash
sudo waydroid shell -- id
# uid=0(root) gid=0(root) groups=0(root)
```

Regular `adb shell` stays `uid=2000(shell)`. Waydroid's patched `adbd` reports `not available in Waydroid` for `adb root` — the LineageOS 18.1 Waydroid image behaves the same way, so this project keeps the same model: root access through the container shell and debug properties. Details in [docs/ROOT.md](docs/ROOT.md).

## What's in the release

| Asset | Description |
| --- | --- |
| `waydroid-android17-debian13-amd64.deb` | Self-contained package: Android 17 images, overlay XML, setup tool, host descriptor patcher |
| `SHA256SUMS` | Checksum for the release package |
| `Packages` | APT repository index for `sudo apt install waydroid-android17` |
| Source code (zip / tar.gz) | GitHub-generated archives of this repository |

Package contents:

- `system.img` — WayDroid-ATV `20261017`, LineageOS 24.0 (Android 17, SDK 37, GAPPS, x86_64)
- `vendor.img` — matching vendor image
- `android.hardware.touchscreen.multitouch.xml` — overlay declaring multitouch features
- `waydroid-android17-setup` — one-command installer
- `waydroid-android17-fix-descriptors` — host AIDL descriptor patch utility

## Build from source

The build script packages the Android images currently linked in `/etc/waydroid-extra/images` together with the files in `deb/`:

```bash
sudo ./build-deb.sh
```

By default the package is written next to the script as `waydroid-android17-debian13-amd64.deb`. Override the output location with `OUT`:

```bash
sudo OUT=/path/to/waydroid-android17-debian13-amd64.deb ./build-deb.sh
```

## Project layout

```text
.
├── build-deb.sh                     # Reproducible Debian package builder
├── deb/
│   ├── control                      # Package metadata and dependencies
│   ├── postinst                     # Post-install guidance
│   ├── overlay/                     # Multitouch feature declaration
│   └── scripts/
│       ├── install.sh               # One-command host setup
│       └── fix-descriptors.sh       # Android 17 AIDL descriptor patch
├── docs/
│   ├── INSTALL.md                   # Install, upgrade, removal
│   ├── ROOT.md                      # Root/debug profile
│   ├── VERIFY.md                    # Verification checklist
│   └── index.html                   # Project landing page (GitHub Pages)
├── assets/                          # Screenshots and social preview
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE
└── THIRD_PARTY_NOTICES.md
```

## FAQ

**Is this the official Waydroid package?** No — it is an unofficial community package for Debian 13 that bundles the WayDroid-ATV Android 17 image and automates host setup.

**Can it run ARM64-only apps and games?** Yes. It uses the image's `libndk_translation.so` to translate ARM64 apps on x86_64, and declares multitouch features so ARM64-only titles are visible in Google Play.

**Does it include Google Play?** Yes. The bundled LineageOS 24.0 image includes Google Play services and the Play Store.

**Why root without `su`?** The debug/root profile follows the classic LineageOS 18.1 image model: `ro.debuggable=1`, `test-keys`, and `adb_root` are enabled, and root is available through `sudo waydroid shell`.

**What are the requirements?** Debian 13 x86_64, Waydroid 1.6.3, `libgbinder >= 1.1.45`, a Wayland desktop session, and roughly 2.7 GB for the package plus Android user data.

**Can I install it with APT?** Yes — add the self-hosted repository shown under [Install](#install) and run `sudo apt install waydroid-android17`. The package is not available from the official Debian archive.

**How do I verify the download?** Release assets include `SHA256SUMS`; run `sha256sum -c SHA256SUMS`.

## Credits

- [Waydroid](https://github.com/waydroid/waydroid) — Android container for Linux
- [WayDroid-ATV](https://github.com/WayDroid-ATV/waydroid-builds) — community LineageOS 24.0 / Android 17 image build
- [LineageOS](https://lineageos.org/) — Android distribution sources
- Debian, libgbinder, and the Android NDK translation stack

See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for licensing and trademark details.

## Contributing

Issues and pull requests are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). If this project saves you time, a ⭐ helps other Waydroid users find it.

## Community

- [Discussions](https://github.com/mdmuntakim/waydroid/discussions) — setup help, tips, and compatibility reports
- [Compatibility reports](https://github.com/mdmuntakim/waydroid/issues/new/choose) — tell us what worked on your system
- [Project page](https://mdmuntakim.github.io/waydroid/) — shareable overview with screenshots and install steps
