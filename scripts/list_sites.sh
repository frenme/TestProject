#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
if [ $# -ne 0 ]; then
  echo "usage: list_sites.sh"
  exit 1
fi
found=0
for path in /etc/apache2/sites-enabled/*.conf; do
  if [ -e "$path" ]; then
    basename "$path" .conf
    found=1
  fi
done
if [ "$found" -eq 0 ]; then
  echo "no sites"
fi
