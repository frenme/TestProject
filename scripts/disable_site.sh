#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
if [ $# -ne 1 ]; then
  echo "usage: disable_site.sh <name>"
  exit 1
fi
NAME="$1"
if ! echo "$NAME" | grep -Eq '^[A-Za-z0-9_-]+$'; then
  echo "error: bad site name"
  exit 1
fi
a2dissite "${NAME}.conf"
apachectl configtest
systemctl reload apache2
echo "disabled ${NAME}"
