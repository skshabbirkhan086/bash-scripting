#!/usr/bin/env bash
# 062 — Build and push registry image
# Usage: 062-docker-push.sh context_directory registry_image_tag
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='062-docker-push.sh context_directory registry_image_tag'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
need 2 "$#"; dir "$1"; [[ $2 == */*:* ]] || die 'Use fully qualified registry image and explicit tag'; require_apply; docker build -t "$2" -- "$1"; docker push "$2"; docker manifest inspect "$2" >/dev/null
