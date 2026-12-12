#!/usr/bin/env sh

# Enables Ly, unless another display manager was chosen at installation time.

set -e

if [ ! -e /etc/systemd/system/display-manager.service ] && ! systemctl is-enabled --quiet ly@tty2.service; then
  echo "Enabling Ly display manager..."
  sudo systemctl enable ly@tty2.service
fi
