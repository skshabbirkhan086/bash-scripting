#!/usr/bin/env bash
# 059 — Mirror Git repository backup
# Usage: 059-git-mirror-backup.sh repository_url destination.git
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='059-git-mirror-backup.sh repository_url destination.git'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 2 "$#"; new_path "$2"; git clone --mirror -- "$1" "$2"; git -C "$2" fsck --full
