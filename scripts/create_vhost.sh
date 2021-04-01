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
BASE="$(cd "$(dirname "$0")/.." && pwd)"
ROOT="/var/www/${NAME}"
mkdir -p "$ROOT"
if [ ! -f "$ROOT/index.html" ]; then
  echo "<h1>${DOMAIN}</h1>" > "$ROOT/index.html"
fi
sed -e "s/__NAME__/${NAME}/g" -e "s/__DOMAIN__/${DOMAIN}/g" "$BASE/templates/vhost.conf.tpl" > "/etc/apache2/sites-available/${NAME}.conf"
echo "created ${NAME}"
