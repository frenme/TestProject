#!/bin/bash
set -euo pipefail
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root"
  exit 1
fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y apache2
a2enmod rewrite
BASE="$(cd "$(dirname "$0")/.." && pwd)"
cp "$BASE/configs/local-log.conf" /etc/apache2/conf-available/local-log.conf
a2enconf local-log
systemctl enable apache2
systemctl restart apache2
apachectl configtest
echo "apache installed"
