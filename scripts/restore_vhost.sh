#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
if [ $# -ne 1 ]; then
  echo "usage: restore_vhost.sh <name>"
  exit 1
fi
NAME="$1"
if ! echo "$NAME" | grep -Eq '^[A-Za-z0-9_-]+$'; then
  echo "error: bad site name"
  exit 1
fi
SRC="/var/backups/apache-vhosts/${NAME}.conf"
if [ ! -f "$SRC" ]; then
  echo "error: missing backup"
  exit 1
fi
cp "$SRC" "/etc/apache2/sites-available/${NAME}.conf"
echo "restored ${NAME}"
