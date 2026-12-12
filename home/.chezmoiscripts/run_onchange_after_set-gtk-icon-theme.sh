#!/usr/bin/env sh

# Sets the icon theme for native Wayland GTK apps (XWayland apps read ~/.config/gtk-3.0/settings.ini).
# NOTE: Noctalia sets the GTK theme itself.

set -e

if [ "$(gsettings get org.gnome.desktop.interface icon-theme 2>/dev/null || true)" != "'Papirus'" ]; then
  echo "Setting GTK icon theme..."
  gsettings set org.gnome.desktop.interface icon-theme Papirus || echo "Could not set GTK icon theme, run 'gsettings set org.gnome.desktop.interface icon-theme Papirus' later."
fi
