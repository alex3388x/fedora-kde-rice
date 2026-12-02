#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp ~/.config/{plasma-org.kde.plasma.desktop-appletsrc,plasmashellrc,plasmarc,kdeglobals,kwinrc,kwinrulesrc,kglobalshortcutsrc,spectaclerc,klipperrc} "$REPO_DIR/config/" 2>/dev/null || true
cp -r ~/.config/kitty "$REPO_DIR/config/" 2>/dev/null || true
FF_PROFILE=$(find ~/.mozilla/firefox -maxdepth 1 -name "*.default-release" | head -n 1)
[ -d "$FF_PROFILE/chrome" ] && cp -r "$FF_PROFILE/chrome" "$REPO_DIR/firefox/"
echo "Configs synced to $REPO_DIR. Run 'git status' to review changes."
