#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "1. Backing up existing KDE configs to ~/kde_config_backup..."
mkdir -p ~/kde_config_backup
cp ~/.config/{plasma-org.kde.plasma.desktop-appletsrc,plasmashellrc,plasmarc,kdeglobals,kwinrc,kwinrulesrc,kglobalshortcutsrc} ~/kde_config_backup/ 2>/dev/null || true

echo "2. Restoring KDE Plasma, KWin, Kitty & Autostart configs..."
cp "$REPO_DIR"/config/*rc ~/.config/
cp -r "$REPO_DIR/config/kitty" ~/.config/ 2>/dev/null || true
mkdir -p ~/.config/autostart
cp "$REPO_DIR/autostart/org.kde.xwaylandvideobridge.desktop" ~/.config/autostart/ 2>/dev/null || true

echo "3. Restoring Plasmoids & KWin Scripts..."
mkdir -p ~/.local/share/{plasma/plasmoids,kwin/scripts,kservices6}
cp -r "$REPO_DIR/local-share/plasma/plasmoids/"* ~/.local/share/plasma/plasmoids/ 2>/dev/null || true
cp -r "$REPO_DIR/local-share/kwin/scripts/"* ~/.local/share/kwin/scripts/ 2>/dev/null || true
ln -sf ~/.local/share/kwin/scripts/krohnkite/metadata.json ~/.local/share/kservices6/krohnkite.desktop 2>/dev/null || true

echo "4. Restoring Wallpaper..."
mkdir -p ~/Pictures/Wallpapers
cp "$REPO_DIR/wallpapers/"* ~/Pictures/Wallpapers/ 2>/dev/null || true

echo "5. Restoring Firefox chrome/ CSS..."
FF_PROFILE=$(find ~/.mozilla/firefox -maxdepth 1 -name "*.default-release" | head -n 1)
if [ -n "$FF_PROFILE" ] && [ -d "$REPO_DIR/firefox/chrome" ]; then
  cp -r "$REPO_DIR/firefox/chrome" "$FF_PROFILE/"
fi

echo "Done! Log out and back in (or run: systemctl --user restart plasma-plasmashell && qdbus-qt6 org.kde.KWin /KWin reconfigure)."
