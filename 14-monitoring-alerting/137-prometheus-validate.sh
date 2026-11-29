#!/usr/bin/env bash
# 137 — Validate Prometheus config and alert rules
# Usage: 137-prometheus-validate.sh prometheus.yml [rule_file ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='137-prometheus-validate.sh prometheus.yml [rule_file ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require promtool
need 1 "$#"; file "$1"; promtool check config "$1"; shift; for p in "$@"; do file "$p"; promtool check rules "$p"; done
