# Wallpaper Animator Cinnamon Fix

Fixes Wallpaper Animator hiding desktop icons on **Linux Mint Cinnamon (X11)**.

## Problem

Wallpaper Animator works correctly, but when a live wallpaper is activated or changed, Nemo desktop icons disappear.

The icons are not deleted—they are simply rendered behind Wallpaper Animator's desktop window.

## Features

- Restores desktop icons automatically
- Works after login
- Works after changing wallpapers
- Uses approximately 0% CPU
- Uses about 1–3 MB RAM

## Installation

Copy the script:

```bash
mkdir -p ~/.local/bin
cp fix-wallpaper-animator.sh ~/.local/bin/
chmod +x ~/.local/bin/fix-wallpaper-animator.sh
```

Copy the service:

```bash
mkdir -p ~/.config/systemd/user
cp fix-wallpaper-animator.service ~/.config/systemd/user/
```

Enable the service:

```bash
systemctl --user daemon-reload
systemctl --user enable --now fix-wallpaper-animator.service
```

## Tested on

- Linux Mint 22.3 Cinnamon
- X11
- Nemo Desktop
- Wallpaper Animator

## Credits

Created by Jackson Hoellering.

Thanks to the Wallpaper Animator developers for making Linux support available.
