# Alpine Touch Desktop for iPad mini 2 (`alpine-im2`)

Lightweight **Alpine Linux 3.24 + OpenRC + Wayland touch desktop** for the **iPad mini 2 (J85 / J86 / J87, Apple A7, 1 GB RAM)**, built on [OrchardLinux/minimal-linux](https://github.com/OrchardLinux/minimal-linux) using Orchard's `apple-4k` kernel, modules, and iOS-extracted hardware drivers.

## Why Alpine on iPad mini 2?
- Uses all Orchard A7 hardware drivers (Wi-Fi, touchscreen, audio, battery, backlight, sleep/resume, buttons) without systemd or Quickshell overhead.
- Runs **Labwc (`WLR_RENDERER=pixman`)** at 2× Retina scale — avoids the `simple-framebuffer` GPU readback bottleneck and PowerVR RAM overhead on 1 GB A7 devices.
- Includes **Waybar** (finger-sized top bar: Apps, Term, Web, Wi-Fi, KB toggle, free RAM, battery, Sleep), **Fuzzel**, **wvkbd** on-screen keyboard, **Foot** terminal, **Epiphany** browser, **NetworkManager (`nmtui`)**, **PipeWire** audio, **`doas`**, and **1.8 GB `zstd` zram swap**.

## Install & Cold-Boot from Bright Black Screen (Apple Silicon Mac)

```sh
# Install Alpine Touch Desktop (after shrinking iOS with Resize APFS)
curl -fsSL https://raw.githubusercontent.com/naufalardh/alpine-im2/main/install-from-pongo.sh | sh

# Future cold boots
curl -fsSL https://raw.githubusercontent.com/naufalardh/alpine-im2/main/install-from-pongo.sh | sh -s -- launch
```

Or if your iPad is already on the bright black PongoOS screen (on direct USB-C-to-Lightning):
```sh
~/.local/bin/orchard-im2 install --no-split --yes --ssh \
  https://github.com/naufalardh/alpine-im2/releases/latest/download/index.toml
```
