#!/usr/bin/env bash
# 058 — Scan Git history for secrets
# Usage: 058-git-secret-scan.sh repo [report=gitleaks.json]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='058-git-secret-scan.sh repo [report=gitleaks.json]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require gitleaks git
need 1 "$#"; dir "$1"; out=${2:-gitleaks.json}; new_path "$out"
gitleaks git --redact=100 --report-format json --report-path "$out" "$1"
