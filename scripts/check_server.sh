#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
apachectl configtest
systemctl status apache2 --no-pager
echo "check done"
