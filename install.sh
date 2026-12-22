#!/bin/bash
# HJ MAC FORENSICS — One-Line macOS Installer (Apple Silicon M1-M4 & Intel)
# Installs MAC FORENSICS.app into /Applications, clears Gatekeeper quarantine, and adds CLI shortcut.
set -e

DMG_URL_RELEASE="https://github.com/HimanshuJangid555/MAC-FORENSIC/releases/latest/download/HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg"
DMG_URL_RAW="https://github.com/HimanshuJangid555/MAC-FORENSIC/raw/main/HJ_MAC_FORENSICS_AppleSilicon_Universal.dmg"
WORK_DIR="$(mktemp -d /tmp/hj_mac_forensics_install.XXXXXX)"
DMG_FILE="$WORK_DIR/HJ_MAC_FORENSICS.dmg"
MNT_DIR="$WORK_DIR/mnt"

cleanup() {
  if mount | grep -q "$MNT_DIR"; then
    hdiutil detach "$MNT_DIR" -quiet || true
  fi
  rm -rf "$WORK_DIR"
}
trap cleanup EXIT

echo "=================================================="
echo "  Installing HJ MAC FORENSICS (macOS Universal)"
echo "=================================================="

if ! curl -fsSL -o "$DMG_FILE" "$DMG_URL_RELEASE" 2>/dev/null; then
  echo "Downloading latest package from main branch..."
  curl -fSL -o "$DMG_FILE" "$DMG_URL_RAW"
fi

mkdir -p "$MNT_DIR"
echo "Mounting installer image..."
hdiutil attach "$DMG_FILE" -mountpoint "$MNT_DIR" -nobrowse -readonly -quiet

APP_SRC="$MNT_DIR/MAC FORENSICS.app"
if [ ! -d "$APP_SRC" ]; then
  echo "Error: MAC FORENSICS.app not found inside DMG."
  exit 1
fi

APP_DST="/Applications/MAC FORENSICS.app"
echo "Installing to $APP_DST..."
if [ -w "/Applications" ]; then
  rm -rf "$APP_DST"
  cp -R "$APP_SRC" "$APP_DST"
  xattr -dr com.apple.quarantine "$APP_DST" 2>/dev/null || true
else
  sudo rm -rf "$APP_DST"
  sudo cp -R "$APP_SRC" "$APP_DST"
  sudo xattr -dr com.apple.quarantine "$APP_DST" 2>/dev/null || true
fi

# Create optional terminal shortcut
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"
cat > "$BIN_DIR/mac-forensics" <<'LAUNCHER'
#!/bin/bash
open "/Applications/MAC FORENSICS.app" "$@"
LAUNCHER
chmod +x "$BIN_DIR/mac-forensics"

echo ""
echo "Installation complete!"
echo "  App Location : /Applications/MAC FORENSICS.app"
echo "  CLI Shortcut : $BIN_DIR/mac-forensics"
echo ""
echo "Tip: Grant Full Disk Access in System Settings -> Privacy & Security"
echo "     to unlock Safari History, knowledgeC.db, TCC.db, and ~/.Trash."
echo ""
open "$APP_DST"
