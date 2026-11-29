#!/usr/bin/env bash
# 019 — File integrity baseline and verification
# Usage: 019-file-integrity.sh init_or_check file checksum_file
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='019-file-integrity.sh init_or_check file checksum_file'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require sha256sum
need 3 "$#"; mode=$1; file "$2"; target=$(realpath -- "$2"); checksum=$3
case "$mode" in
 init) new_path "$checksum"; sha256sum -- "$target" > "$checksum";;
 check) file "$checksum"; expected=$(cut -c1-64 "$checksum"); actual=$(sha256sum -- "$target"); [[ $expected =~ ^[a-f0-9]{64}$ && ${actual:0:64} == "$expected" ]] || die 'File checksum mismatch'; log INFO 'Checksum matches';;
 *) die "$USAGE";; esac
