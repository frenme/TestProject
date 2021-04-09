#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
if [ $# -gt 1 ]; then
  echo "usage: check_server.sh [url]"
  exit 1
fi
apachectl configtest
systemctl status apache2 --no-pager
if [ $# -eq 1 ]; then
  code="$(curl -s -o /dev/null -w "%{http_code}" "$1")"
  echo "status ${code}"
  if [ "$code" != "200" ]; then
    echo "error: bad status"
    exit 1
  fi
fi
echo "check done"
