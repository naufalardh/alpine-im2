#!/bin/sh
# Install or cold-boot Alpine Touch Desktop on iPad mini 2 (J85/J86/J87) from an Apple Silicon Mac
# using checkra1n 0.12.4 + pongo-0124.bin + direct-Pongo orchard-im2.
#
# Usage:
#   sh install-from-pongo.sh           # install Alpine Touch Desktop (after Resize APFS)
#   sh install-from-pongo.sh launch    # cold-boot an existing install
set -eu

REPO="naufalardh/alpine-im2"
BASE_URL="https://github.com/$REPO/releases/latest/download"
MODE="${1:-install}"

IM2_DIR="$HOME/omarchy-im2"
PONGO="$IM2_DIR/pongo-0124.bin"
ORCHARD="$HOME/.local/bin/orchard-im2"
CHECKRA1N="/Applications/checkra1n.app/Contents/MacOS/checkra1n"

mkdir -p "$IM2_DIR" "$HOME/.local/bin"

if [ ! -f "$PONGO" ]; then
  echo "Downloading pongo-0124.bin..."
  curl -fsSL --retry 3 -o "$PONGO" "$BASE_URL/pongo-0124.bin"
fi

if [ ! -x "$ORCHARD" ]; then
  echo "Downloading orchard-im2..."
  curl -fsSL --retry 3 -o "$ORCHARD" "$BASE_URL/orchard-im2-macos-arm64"
  chmod +x "$ORCHARD"
fi

if ! "$ORCHARD" devices 2>/dev/null | grep -q "pongo"; then
  echo ""
  echo "iPad is not in PongoOS (bright black screen) yet."
  if [ ! -x "$CHECKRA1N" ]; then
    echo "Install checkra1n 0.12.4 into /Applications/checkra1n.app first, then re-run."
    exit 1
  fi
  echo "1. Connect the iPad using a USB hub + USB-A-to-Lightning cable."
  echo "2. Click Start in checkra1n and follow the DFU steps until the iPad hits the bright black screen."
  echo "3. At the bright black screen, swap to a direct USB-C-to-Lightning cable."
  echo ""
  "$CHECKRA1N" -p -k "$PONGO" &
  CR_PID=$!
  while ! "$ORCHARD" devices 2>/dev/null | grep -q "pongo"; do
    sleep 1
  done
  kill "$CR_PID" 2>/dev/null || true
fi

echo "PongoOS detected:"
"$ORCHARD" devices

case "$MODE" in
  install)
    exec "$ORCHARD" install --no-split --yes --ssh "$BASE_URL/index.toml"
    ;;
  launch)
    exec "$ORCHARD" launch
    ;;
  *)
    echo "Usage: $0 [install|launch]"
    exit 1
    ;;
esac
