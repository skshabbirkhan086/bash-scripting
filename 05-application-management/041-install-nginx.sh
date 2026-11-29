#!/usr/bin/env bash
# 041 — Install and configure Nginx
# Usage: 041-install-nginx.sh [port=8080]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='041-install-nginx.sh [port=8080]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require apt-get systemctl curl
port=${1:-8080}; positive "$port"; ((port<=65535)) || die 'Invalid port'; require_apply; ((EUID==0)) || die 'Run as root'
apt-get update; apt-get install -y nginx
conf=/etc/nginx/conf.d/devops-bash-lab.conf; new_path "$conf"
printf 'server { listen %s; server_name localhost; location / { return 200 "DevOps Bash lab\\n"; } }\n' "$port" > "$conf"
if ! nginx -t; then rm -- "$conf"; die 'Invalid configuration'; fi
systemctl enable --now nginx; systemctl reload nginx; require curl; healthy "http://127.0.0.1:$port/"
