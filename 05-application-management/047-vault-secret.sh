#!/usr/bin/env bash
# 047 — Retrieve Vault KV secret securely
# Usage: 047-vault-secret.sh mount secret_path output.json
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='047-vault-secret.sh mount secret_path output.json'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require vault jq
need 3 "$#"; new_path "$3"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT
vault kv get -mount="$1" -format=json "$2" | jq -e '.data.data | objects' > "$tmp"
cp -- "$tmp" "$3"; chmod 600 "$3"; log INFO 'Secret retrieved to private file'
