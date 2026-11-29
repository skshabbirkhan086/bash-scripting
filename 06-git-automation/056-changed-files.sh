#!/usr/bin/env bash
# 056 — List changed files between commits
# Usage: 056-changed-files.sh repo from_ref to_ref
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='056-changed-files.sh repo from_ref to_ref'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 3 "$#"; a=$(git -C "$1" rev-parse --verify --end-of-options "$2^{commit}"); b=$(git -C "$1" rev-parse --verify --end-of-options "$3^{commit}"); git -C "$1" diff --name-status "$a" "$b" --
