#!/usr/bin/env bash
# 148 — Velero namespace backup or mapped restore
# Usage: 148-velero-namespace-recovery.sh backup_or_restore name namespace [backup_name target_namespace]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='148-velero-namespace-recovery.sh backup_or_restore name namespace [backup_name target_namespace]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require velero kubectl jq
need 3 "$#"; kube_guard; mode=$1; name=$2; ns=$3; opts=(--kubecontext "$KUBE_CONTEXT"); case "$mode" in
 backup) velero "${opts[@]}" backup create "$name" --include-namespaces "$ns" --wait; velero "${opts[@]}" backup get "$name" -o json | jq -e '.status.phase=="Completed"';;
 restore) need 5 "$#"; [[ $ns != "$5" ]] || die 'Restore to a different namespace'; existing=$(k get namespace "$5" --ignore-not-found -o name); if [[ -n $existing ]]; then die 'Target namespace already exists'; fi; velero "${opts[@]}" restore create "$name" --from-backup "$4" --include-namespaces "$ns" --namespace-mappings "$ns:$5" --include-cluster-resources=false --wait; velero "${opts[@]}" restore get "$name" -o json | jq -e '.status.phase=="Completed"'; k -n "$5" get pods,pvc;;
 *) die "$USAGE";; esac
