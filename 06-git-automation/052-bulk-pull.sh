#!/usr/bin/env bash
# 052 — Fast-forward multiple Git repositories
# Usage: 052-bulk-pull.sh parent_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='052-bulk-pull.sh parent_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 1 "$#"; dir "$1"; require_apply; bad=0
for repo in "$1"/*; do [[ -e $repo/.git ]] || continue; if [[ -n $(git -C "$repo" status --porcelain) ]]; then log WARN "Dirty: $repo"; bad=1; continue; fi; if ! git -C "$repo" pull --ff-only; then bad=1; fi; done; exit "$bad"
