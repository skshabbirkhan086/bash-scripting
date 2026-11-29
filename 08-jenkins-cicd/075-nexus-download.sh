#!/usr/bin/env bash
# 075 — Download and verify Nexus artifact
# Usage: 075-nexus-download.sh artifact_url output_file expected_sha256
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='075-nexus-download.sh artifact_url output_file expected_sha256'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl sha256sum
need 3 "$#"; new_path "$2"; [[ $3 =~ ^[0-9a-fA-F]{64}$ ]] || die 'Expected SHA-256'; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT
http -o "$tmp" "$1"; actual=$(sha256sum "$tmp"); [[ ${actual:0:64} == "${3,,}" ]] || die 'Artifact checksum mismatch'; cp -- "$tmp" "$2"
