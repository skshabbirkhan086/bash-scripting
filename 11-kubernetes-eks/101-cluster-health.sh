#!/usr/bin/env bash
# 101 — Kubernetes cluster health report
# Usage: 101-cluster-health.sh [output_directory=cluster-health]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='101-cluster-health.sh [output_directory=cluster-health]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
out=${1:-cluster-health}; new_path "$out"; mkdir -p -- "$out"; k get nodes -o json > "$out/nodes.json"; k get pods -A -o json > "$out/pods.json"; k get events -A -o json > "$out/events.json"
jq -r '.items[]|[.metadata.name,([.status.conditions[]|select(.type=="Ready")|.status]|first//"Unknown")]|@tsv' "$out/nodes.json"; jq -r '.items[]|[.metadata.namespace,.metadata.name,.status.phase]|@tsv' "$out/pods.json"
jq -e '(.items|length)>0 and all(.items[];any(.status.conditions[];.type=="Ready" and .status=="True"))' "$out/nodes.json" >/dev/null && jq -e 'all(.items[];.status.phase=="Succeeded" or (.status.phase=="Running" and any(.status.conditions[]?;.type=="Ready" and .status=="True")))' "$out/pods.json" >/dev/null
