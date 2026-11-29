#!/usr/bin/env bash
# 027 — Failed SSH login report
# Usage: 027-ssh-failures.sh [since=24_hours_ago]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='027-ssh-failures.sh [since=24_hours_ago]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require journalctl grep
since=${1:-24 hours ago}; journal=$(mktemp); trap 'rm -f -- "$journal"' EXIT
journalctl --since "$since" -u ssh.service -u sshd.service --no-pager > "$journal"
if grep -Ei 'failed password|authentication failure|invalid user' "$journal"; then :; else rc=$?; ((rc==1)) || exit "$rc"; fi
