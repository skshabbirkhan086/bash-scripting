#!/usr/bin/env bash
# 096 — Recover a versioned S3 object to a local file
# Usage: 096-s3-version-recovery.sh bucket object_key version_id output_file
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='096-s3-version-recovery.sh bucket object_key version_id output_file'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 4 "$#"; new_path "$4"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; aws s3api get-object --bucket "$1" --key "$2" --version-id "$3" "$tmp" >/dev/null; cp -- "$tmp" "$4"; sha256sum -- "$4"
