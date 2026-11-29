#!/usr/bin/env bash
# 117 — Update deployment image in GitOps repository
# Usage: 117-gitops-image-update.sh repo relative_manifest deployment container new_image [remote=origin]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='117-gitops-image-update.sh repo relative_manifest deployment container new_image [remote=origin]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git yq jq
need 5 "$#"; repo=$(realpath -- "$1"); path=$(realpath -- "$repo/$2"); [[ $path == "$repo/"* ]] || die 'Manifest outside repo'; file "$path"; [[ -z $(git -C "$repo" status --porcelain) ]] || die 'Dirty worktree'; git -C "$repo" ls-files --error-unmatch -- "$path" >/dev/null; export DEPLOYMENT=$3 CONTAINER=$4 NEW_IMAGE=$5
documents=$(yq eval-all -o=json -I=0 ' . ' "$path" | jq -s 'length'); [[ $documents == 1 ]] || die 'Expected one YAML document'; matches=$(yq eval '[select(.kind == "Deployment" and .metadata.name == strenv(DEPLOYMENT)) | .spec.template.spec.containers[] | select(.name == strenv(CONTAINER))] | length' "$path"); [[ $matches == 1 ]] || die 'Expected exactly one matching container in a single-document manifest'; require_apply
branch=$(git -C "$repo" symbolic-ref --short HEAD); yq eval -i '(.spec.template.spec.containers[] | select(.name == strenv(CONTAINER)).image) = strenv(NEW_IMAGE)' "$path"; if git -C "$repo" diff --quiet -- "$path"; then log INFO 'Image unchanged'; exit 0; fi; git -C "$repo" add -- "$path"; git -C "$repo" commit -m "deploy: update $CONTAINER image"; if [[ ${PUSH:-0} == 1 ]]; then git -C "$repo" push "${6:-origin}" "HEAD:refs/heads/$branch"; fi
