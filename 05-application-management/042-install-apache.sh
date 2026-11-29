#!/usr/bin/env bash
# 042 — Install and configure Apache
# Usage: 042-install-apache.sh [port=8081]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='042-install-apache.sh [port=8081]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require apt-get systemctl
port=${1:-8081}; positive "$port"; ((port<=65535 && port!=80 && port!=443)) || die 'Choose a nondefault port'; require_apply; ((EUID==0)) || die 'Run as root'
apt-get update; apt-get install -y apache2
conf=/etc/apache2/conf-available/devops-bash-lab.conf; new_path "$conf"
printf 'Listen %s\n<VirtualHost *:%s>\n DocumentRoot /var/www/html\n</VirtualHost>\n' "$port" "$port" > "$conf"
a2enconf devops-bash-lab
if ! apache2ctl configtest; then a2disconf devops-bash-lab; rm -- "$conf"; die 'Invalid configuration'; fi
systemctl enable --now apache2; systemctl reload apache2; require curl; healthy "http://127.0.0.1:$port/"
