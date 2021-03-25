#!/bin/bash
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "usage: enable_site.sh <name>"
  exit 1
fi
NAME="$1"
a2ensite "${NAME}.conf"
apachectl configtest
systemctl reload apache2
echo "enabled ${NAME}"
