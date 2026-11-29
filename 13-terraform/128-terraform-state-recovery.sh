#!/usr/bin/env bash
# 128 — Recover historical S3 Terraform state to local file
# Usage: 128-terraform-state-recovery.sh bucket state_key version_id recovered.tfstate
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='128-terraform-state-recovery.sh bucket state_key version_id recovered.tfstate'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 4 "$#"; new_path "$4"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; aws s3api get-object --bucket "$1" --key "$2" --version-id "$3" "$tmp" >/dev/null; jq -e 'type=="object" and has("serial") and has("lineage")' "$tmp" >/dev/null; cp -- "$tmp" "$4"; chmod 600 "$4"; jq '{serial,lineage,terraform_version}' "$4"
