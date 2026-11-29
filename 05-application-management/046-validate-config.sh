#!/usr/bin/env bash
# 046 — Validate JSON and YAML syntax
# Usage: 046-validate-config.sh configuration_file [file ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='046-validate-config.sh configuration_file [file ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require jq yq
need 1 "$#"; for p in "$@"; do file "$p"; case "$p" in *.json) jq -s -e 'length==1' "$p" >/dev/null;; *.yaml|*.yml) yq eval '.' "$p" >/dev/null;; *) die "Unsupported extension: $p";; esac; log INFO "Valid syntax: $p"; done
