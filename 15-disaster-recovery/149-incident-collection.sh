#!/usr/bin/env bash
# 149 — Collect Kubernetes and optional AWS incident diagnostics
# Usage: 149-incident-collection.sh namespace output_directory [eks_cluster_name]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='149-incident-collection.sh namespace output_directory [eks_cluster_name]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
need 2 "$#"; new_path "$2"; mkdir -p -- "$2"; ns=$1; out=$2; bad=0
capture() { local name=$1; shift; if ! "$@" > "$out/$name" 2>&1; then log WARN "Capture failed: $name"; bad=1; fi; }
capture pods.txt k -n "$ns" get pods -o wide; capture events.txt k -n "$ns" get events --sort-by=.metadata.creationTimestamp; capture nodes.txt k get nodes -o wide; capture workloads.txt k -n "$ns" get deployments,statefulsets,daemonsets,pvc,services; capture metrics.txt k -n "$ns" top pods; capture describe.txt k -n "$ns" describe pods
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd); if ! bash "$script_dir/../11-kubernetes-eks/104-namespace-logs.sh" "$ns" "$out/logs" 100; then bad=1; fi
if [[ -n ${3:-} ]]; then require aws; capture eks.json aws eks describe-cluster --name "$3" --output json; fi; exit "$bad"
