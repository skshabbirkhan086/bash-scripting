#!/usr/bin/env bash
# 023 — Inactive Linux user report
# Usage: 023-inactive-users.sh [days=90]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='023-inactive-users.sh [days=90]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require lastlog awk
days=${1:-90}; positive "$days"; lastlog -b "$days"
