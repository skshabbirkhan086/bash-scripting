#!/usr/bin/env bash
# 048 — Retrieve Consul KV configuration
# Usage: 048-consul-config.sh key output_file
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='048-consul-config.sh key output_file'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require consul
need 2 "$#"; new_path "$2"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT
consul kv get -raw "$1" > "$tmp"; cp -- "$tmp" "$2"; chmod 600 "$2"; log INFO 'Configuration retrieved'
