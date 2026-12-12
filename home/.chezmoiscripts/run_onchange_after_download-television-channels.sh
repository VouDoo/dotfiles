#!/usr/bin/env sh

# Downloads the television community channels once.

set -e

if [ ! -f "$HOME/.config/television/cable/fish-history.toml" ]; then
  echo "Downloading television channels..."
  tv update-channels || echo "Could not download television channels, run 'tv update-channels' later."
fi
