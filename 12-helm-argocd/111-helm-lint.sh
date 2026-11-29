#!/usr/bin/env bash
# 111 — Lint Helm chart
# Usage: 111-helm-lint.sh chart_directory [values.yaml]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='111-helm-lint.sh chart_directory [values.yaml]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm
need 1 "$#"; dir "$1"; opts=(); if [[ -n ${2:-} ]]; then file "$2"; opts=(-f "$2"); fi; helm lint --strict "$1" "${opts[@]}"
