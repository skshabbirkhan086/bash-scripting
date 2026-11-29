#!/usr/bin/env bash
# 087 — S3 bucket security audit
# Usage: 087-s3-security-audit.sh [bucket ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='087-s3-security-audit.sh [bucket ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
if (($#)); then buckets=("$@"); else names=$(aws s3api list-buckets --output json | jq -r '.Buckets[].Name'); mapfile -t buckets <<< "$names"; fi
bad=0
for b in "${buckets[@]}"; do [[ -n $b ]] || continue; printf '\n== %s ==\n' "$b"; for op in get-bucket-encryption get-bucket-versioning get-public-access-block; do if ! aws s3api "$op" --bucket "$b" --output json; then log WARN "$op missing or inaccessible for $b"; bad=1; fi; done; done; exit "$bad"
