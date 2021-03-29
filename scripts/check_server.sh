#!/bin/bash
set -euo pipefail
apachectl configtest
systemctl status apache2 --no-pager
echo "check done"
