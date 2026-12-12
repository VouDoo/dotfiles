#!/usr/bin/env sh

# Downloads the tldr pages once, so tldr (and cheat) work offline.

set -e

if ! tldr --list >/dev/null 2>&1; then
  echo "Downloading tldr pages..."
  tldr --update || echo "Could not download tldr pages, run 'tldr --update' later."
fi
