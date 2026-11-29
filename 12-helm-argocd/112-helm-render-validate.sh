#!/usr/bin/env bash
# 112 — Render and schema-validate Helm templates
# Usage: 112-helm-render-validate.sh chart_directory release namespace output.yaml [values.yaml]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='112-helm-render-validate.sh chart_directory release namespace output.yaml [values.yaml]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm kubeconform
need 4 "$#"; dir "$1"; new_path "$4"; opts=(); if [[ -n ${5:-} ]]; then file "$5"; opts=(-f "$5"); fi; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; helm template "$2" "$1" -n "$3" "${opts[@]}" > "$tmp"; kubeconform -strict -summary "$tmp"; cp -- "$tmp" "$4"
