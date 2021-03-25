#!/bin/bash
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "usage: disable_site.sh <name>"
  exit 1
fi
NAME="$1"
a2dissite "${NAME}.conf"
apachectl configtest
systemctl reload apache2
echo "disabled ${NAME}"
