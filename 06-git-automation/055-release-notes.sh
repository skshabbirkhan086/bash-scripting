#!/usr/bin/env bash
# 055 — Generate release notes between tags
# Usage: 055-release-notes.sh repo from_ref to_ref [output=release-notes.md]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='055-release-notes.sh repo from_ref to_ref [output=release-notes.md]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 3 "$#"; a=$(git -C "$1" rev-parse --verify --end-of-options "$2^{commit}"); b=$(git -C "$1" rev-parse --verify --end-of-options "$3^{commit}"); out=${4:-release-notes.md}; new_path "$out"
{ printf '# Release notes: %s to %s\n\n' "$2" "$3"; git -C "$1" log --format='- %h %s' "$a..$b"; } > "$out"
