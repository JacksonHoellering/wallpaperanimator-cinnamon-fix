# Wallpaper Animator Cinnamon Fix

A lightweight workaround for **Wallpaper Animator** on **Linux Mint Cinnamon (X11)** that automatically restores desktop icons hidden behind the live wallpaper.

---

## Problem

Wallpaper Animator works correctly, but when a live wallpaper is activated or changed, **Nemo desktop icons disappear**.

The icons are **not deleted**—they are simply rendered behind Wallpaper Animator's desktop window due to the window stacking order.

---

## Features

- ✅ Restores desktop icons automatically
- ✅ Works after login
- ✅ Works after changing wallpapers
- ✅ Uses approximately **0% CPU**
- ✅ Uses about **1–3 MB RAM**
- ✅ Runs as a **systemd user service**

---

## Tested On

- Linux Mint 22.3 Cinnamon
- Cinnamon Desktop
- X11
- Nemo Desktop
- Wallpaper Animator

---

## Installation

### 1. Download this repository

Either click **Code → Download ZIP** on GitHub and extract it,

**OR**

Clone it using Git:

```bash
git clone https://github.com/JacksonHoellering/wallpaperanimator-cinnamon-fix.git
cd wallpaperanimator-cinnamon-fix
```

### 2. Install the script

```bash
mkdir -p ~/.local/bin
cp fix-wallpaper-animator.sh ~/.local/bin/
chmod +x ~/.local/bin/fix-wallpaper-animator.sh
```

### 3. Install the systemd service

```bash
mkdir -p ~/.config/systemd/user
cp fix-wallpaper-animator.service ~/.config/systemd/user/
```

### 4. Enable the service

```bash
systemctl --user daemon-reload
systemctl --user enable --now fix-wallpaper-animator.service
```

### 5. Verify

```bash
systemctl --user status fix-wallpaper-animator.service
```

You should see:

```text
Active: active (running)
```

---

## Uninstall

```bash
systemctl --user disable --now fix-wallpaper-animator.service

rm ~/.config/systemd/user/fix-wallpaper-animator.service
rm ~/.local/bin/fix-wallpaper-animator.sh

systemctl --user daemon-reload
```

---

## How It Works

Wallpaper Animator creates a desktop window that is stacked above Nemo's desktop window on Cinnamon.

This service periodically raises the Nemo desktop windows back above Wallpaper Animator, allowing desktop icons to remain visible while the live wallpaper continues to animate normally.

---

## Credits

Created by **Jackson Hoellering**

Thanks to the Wallpaper Animator developers for bringing native live wallpapers to Linux.

This project is intended as a temporary workaround until an official fix is available.

If the issue is resolved in Wallpaper Animator, this workaround should no longer be necessary.

---

## License

This project is licensed under the **MIT License**.
