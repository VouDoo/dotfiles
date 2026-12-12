#!/usr/bin/env sh

# Sets fish as the login shell.
# NOTE: /usr/bin/fish is the path listed in /etc/shells ('command -v' may return /usr/sbin/fish).

set -e

if [ "$(basename "$(getent passwd "$USER" | cut -d: -f7)")" != "fish" ]; then
  echo "Setting Fish as the default shell..."
  sudo chsh --shell /usr/bin/fish "$USER"
fi
