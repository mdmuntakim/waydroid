# Installation guide

## Requirements

| Component | Version / notes |
| --- | --- |
| Host OS | Debian 13 (Trixie), x86_64 |
| Waydroid | 1.6.3 |
| libgbinder | >= 1.1.45 |
| Python | Python 3 (installed by Waydroid) |
| Desktop | Wayland session (KDE Plasma, GNOME, etc.) |
| Disk | ~2.7 GB installed package + Android user data |

Set up Waydroid before installing this package if it is not already present:

```bash
sudo apt install waydroid
```

## Install the package

### Option A — APT repository (recommended)

Add the repository and install `waydroid-android17` like any other package:

```bash
echo 'deb [trusted=yes] https://github.com/mdmuntakim/waydroid/releases/latest/download/ ./' \
  | sudo tee /etc/apt/sources.list.d/waydroid-android17.list

sudo apt update
sudo apt install waydroid-android17
sudo waydroid-android17-setup
```

The repository is flat metadata hosted alongside the release assets; `apt`
downloads the 1.8 GB `.deb` directly from the [latest release](https://github.com/mdmuntakim/waydroid/releases/latest). `[trusted=yes]` is used because the metadata is self-hosted and not signed with a Debian archive key.

### Option B — download the `.deb` directly

Download the package and its checksum from the [latest release](https://github.com/mdmuntakim/waydroid/releases/latest):

```bash
wget https://github.com/mdmuntakim/waydroid/releases/latest/download/waydroid-android17-debian13-amd64.deb
wget https://github.com/mdmuntakim/waydroid/releases/latest/download/SHA256SUMS
sha256sum -c SHA256SUMS
```

Install the package and run the setup tool:

```bash
sudo apt install ./waydroid-android17-debian13-amd64.deb
sudo waydroid-android17-setup
```

The setup tool:

1. Stops any running Waydroid session and container.
2. Links the bundled `system.img` and `vendor.img` into `/etc/waydroid-extra/images`.
   Existing different images are backed up with a timestamp.
3. Removes stale translation overrides from `/var/lib/waydroid/waydroid.cfg`
   and writes the debug/root profile into its `[properties]` section.
   The previous config is backed up as `waydroid.cfg.before-<timestamp>.bak`.
4. Runs `waydroid init -f -i /etc/waydroid-extra/images` offline.
5. Installs the multitouch feature overlay into `/var/lib/waydroid/overlay`
   and `/var/lib/waydroid/overlay_rw`.
6. Applies the Android 17 host interface descriptor patch.

## Start Waydroid

Run these commands as your **normal desktop user**, never with `sudo`:

```bash
nohup waydroid session start >/dev/null 2>&1 &
waydroid show-full-ui
```

Check status at any time:

```bash
waydroid status
```

The first boot can take a minute while Android initializes its user data.

## Upgrading from an existing Waydroid install

The setup tool keeps timestamped backups of replaced images and config, and
leaves Android user data in place under `~/.local/share/waydroid`.

After switching images, if an existing Google Play installation still shows
outdated device capabilities, reset Play Store data once and sign in again:

```bash
sudo waydroid shell -- pm clear com.android.vending
```

## Re-applying the host descriptor patch

If a `waydroid` package update replaces the host interface files, apply the
patch again:

```bash
sudo /usr/share/waydroid-android17/scripts/fix-descriptors.sh
```

## Remove

```bash
sudo apt remove waydroid-android17
```

Removing the package removes the packaged files under `/usr/share` and the
convenience commands. Images linked into `/etc/waydroid-extra/images` remain
available until you remove them manually.

If you added the APT repository, remove it with:

```bash
sudo rm -f /etc/apt/sources.list.d/waydroid-android17.list
sudo apt update
```
