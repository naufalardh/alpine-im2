# Alpine XFCE Desktop for iPad mini 2 (`alpine-im2`)

Raspberry Pi OS–style **Alpine Linux 3.24 + OpenRC + XFCE 4.20 desktop** (on `labwc` Wayland) for the **iPad mini 2 (J85 / J86 / J87, Apple A7, 1 GB RAM)**, built on [OrchardLinux/minimal-linux](https://github.com/OrchardLinux/minimal-linux) using Orchard's `apple-4k` kernel, modules, and iOS-extracted hardware drivers.

## Why Alpine + XFCE on iPad mini 2?
- **Full Raspberry Pi OS–style desktop (~200–250 MB idle RAM):** top taskbar with **Whisker Start Menu**, quick-launchers (Web, Files, Terminal, On-Screen Keyboard), desktop wallpaper & icons (`xfdesktop`), **Thunar** file manager, **Mousepad** text editor, **Ristretto** image viewer, **XFCE Settings**, **Task Manager**, **Epiphany** browser, and **PipeWire** audio.
- **Wi-Fi ready out of the box:** `NetworkManager` (`dhcp=internal`, `auth-polkit=false`, `wifi.scan-rand-mac-address=no` for Apple Broadcom), `wpa_supplicant`, `wireless-regdb`, top-panel **`nm-applet`** Wi-Fi GUI, plus `nmcli` and `nmtui`.
- **Smooth on 1 GB A7:** runs `labwc` (`WLR_RENDERER=pixman`) at 2× Retina HiDPI scale (`768×1024` logical) + **1.8 GB `zstd` zram swap** + XWayland compatibility.

## Install on iPad mini 2 (macOS Apple Silicon, checkra1n 0.12.4)

1. Boot the iPad to the **bright black PongoOS screen** via `checkra1n 0.12.4` on your USB-A hub, then swap to your **direct USB-C-to-Lightning** cable:
   ```sh
   /Applications/checkra1n.app/Contents/MacOS/checkra1n -p -k ~/omarchy-im2/pongo-0124.bin
   ```
2. Flash Alpine XFCE directly over the Linux partition (iOS stays untouched):
   ```sh
   ~/.local/bin/orchard-im2 install --no-split --yes --ssh \
     https://github.com/naufalardh/alpine-im2/releases/latest/download/index.toml
   ```
   Or use the one-command helper:
   ```sh
   curl -fsSL https://raw.githubusercontent.com/naufalardh/alpine-im2/main/install-from-pongo.sh | sh
   ```

For future cold boots (after a reboot or power-off):
```sh
curl -fsSL https://raw.githubusercontent.com/naufalardh/alpine-im2/main/install-from-pongo.sh | sh -s -- launch
```
