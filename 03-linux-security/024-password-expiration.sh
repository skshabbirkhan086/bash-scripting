#!/usr/bin/env bash
# 024 — Password expiration audit
# Usage: 024-password-expiration.sh user [user ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='024-password-expiration.sh user [user ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require chage
need 1 "$#"; for u in "$@"; do printf '\n== %s ==\n' "$u"; chage -l -- "$u"; done
