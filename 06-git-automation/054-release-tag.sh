#!/usr/bin/env bash
# 054 — Create annotated release tag
# Usage: 054-release-tag.sh repo tag [commit=HEAD]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='054-release-tag.sh repo tag [commit=HEAD]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 2 "$#"; repo=$1; tag=$2; ref=${3:-HEAD}; git check-ref-format "refs/tags/$tag"; [[ $tag != -* ]] || die 'Invalid tag'; [[ -z $(git -C "$repo" status --porcelain) ]] || die 'Dirty worktree'; commit=$(git -C "$repo" rev-parse --verify --end-of-options "$ref^{commit}"); require_apply
git -C "$repo" tag -a -m "Release $tag" -- "$tag" "$commit"
