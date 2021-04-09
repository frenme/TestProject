#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
if [ $# -ne 2 ]; then
  echo "usage: create_vhost.sh <name> <domain>"
  exit 1
fi
NAME="$1"
DOMAIN="$2"
if ! echo "$NAME" | grep -Eq '^[A-Za-z0-9_-]+$'; then
  echo "error: bad site name"
  exit 1
fi
if ! echo "$DOMAIN" | grep -Eq '^[A-Za-z0-9.-]+$'; then
  echo "error: bad domain"
  exit 1
fi
BASE="$(cd "$(dirname "$0")/.." && pwd)"
ROOT="/var/www/${NAME}"
mkdir -p "$ROOT"
if [ -f "/etc/apache2/sites-available/${NAME}.conf" ]; then
  cp "/etc/apache2/sites-available/${NAME}.conf" "/etc/apache2/sites-available/${NAME}.conf.bak"
fi
if [ ! -f "$ROOT/index.html" ]; then
  echo "<h1>${DOMAIN}</h1>" > "$ROOT/index.html"
fi
sed -e "s/__NAME__/${NAME}/g" -e "s/__DOMAIN__/${DOMAIN}/g" "$BASE/templates/vhost.conf.tpl" > "/etc/apache2/sites-available/${NAME}.conf"
echo "created ${NAME}"
