#!/usr/bin/env bash
# 036 — TLS certificate expiration check
# Usage: 036-ssl-expiration.sh hostname [port=443] [warning_days=30]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='036-ssl-expiration.sh hostname [port=443] [warning_days=30]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require openssl timeout
need 1 "$#"; host=$1; port=${2:-443}; days=${3:-30}; positive "$port"; ((port<=65535)) || die 'Invalid port'; uint "$days"
cert=$(mktemp); trap 'rm -f -- "$cert"' EXIT
timeout 15 openssl s_client -connect "$host:$port" -servername "$host" -verify_hostname "$host" -verify_return_error </dev/null > "$cert"
openssl x509 -in "$cert" -noout -subject -enddate
openssl x509 -in "$cert" -noout -checkend "$((days*86400))" || die 'Certificate expires within warning period'
