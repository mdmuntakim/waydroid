# Contributing

Thanks for taking an interest in this project!

## Reporting

- Use GitHub Issues for installation questions, compatibility reports, and
  feature requests.
- Include the output of the relevant commands from [docs/VERIFY.md](docs/VERIFY.md)
  and your host/desktop details (Debian version, Waydroid version, Wayland
  compositor).

## Pull requests

1. Fork the repository and create a topic branch.
2. Keep shell scripts POSIX/bash clean (`bash -n` must pass).
3. Update `README.md` or `docs/` when behaviour changes.
4. Describe what you tested and the result in the pull request.

## Scope

This repository contains packaging, host integration, and documentation for a
community Android 17 Waydroid image. Upstream Android image issues belong with
[WayDroid-ATV](https://github.com/WayDroid-ATV/waydroid-builds); host Waydroid
issues belong with [Waydroid](https://github.com/waydroid/waydroid).
