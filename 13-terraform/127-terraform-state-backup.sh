#!/usr/bin/env bash
# 127 — Backup Terraform state to a private local file
# Usage: 127-terraform-state-backup.sh directory output.tfstate
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='127-terraform-state-backup.sh directory output.tfstate'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform jq
need 2 "$#"; dir "$1"; new_path "$2"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; terraform -chdir="$1" state pull > "$tmp"; jq -e 'type=="object" and has("serial") and has("lineage")' "$tmp" >/dev/null; cp -- "$tmp" "$2"; chmod 600 "$2"; sha256sum -- "$2"
