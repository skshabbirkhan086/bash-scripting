#!/usr/bin/env bash
# 060 — Report uncommitted repository changes
# Usage: 060-dirty-repositories.sh parent_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='060-dirty-repositories.sh parent_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 1 "$#"; dir "$1"; bad=0
for repo in "$1"/*; do [[ -e $repo/.git ]] || continue; status=$(git -C "$repo" status --porcelain); if [[ -n $status ]]; then printf '\n%s\n%s\n' "$repo" "$status"; bad=1; fi; done; exit "$bad"
