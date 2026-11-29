#!/usr/bin/env bash
# 049 — Symlink-based release deployment and rollback
# Usage: 049-symlink-deploy-rollback.sh current_symlink new_release_directory service health_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='049-symlink-deploy-rollback.sh current_symlink new_release_directory service health_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl curl realpath
need 4 "$#"; current=$1; [[ -L $current ]] || die 'Existing release symlink required'; dir "$2"; old=$(realpath -- "$current"); new=$(realpath -- "$2"); dir "$old"; [[ $old != "$new" ]] || die 'Already current release'; require_apply
parent=$(dirname -- "$current"); tmp=$(mktemp -d "$parent/.release.XXXXXX"); trap 'rm -rf -- "$tmp"' EXIT
switch_release() { ln -s -- "$1" "$tmp/link"; mv -Tf -- "$tmp/link" "$current"; }
switch_release "$new"
if systemctl restart -- "$3" && retry 5 2 healthy "$4"; then log INFO 'Release healthy'; else switch_release "$old"; systemctl restart -- "$3"; retry 5 2 healthy "$4" || die 'Rollback health failed'; die 'Deployment failed; previous release restored'; fi
