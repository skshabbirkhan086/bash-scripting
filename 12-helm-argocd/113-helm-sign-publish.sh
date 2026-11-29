#!/usr/bin/env bash
# 113 — Package sign and publish Helm chart
# Usage: 113-helm-sign-publish.sh chart_directory output_directory signing_key_name secret_keyring public_keyring oci_registry
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='113-helm-sign-publish.sh chart_directory output_directory signing_key_name secret_keyring public_keyring oci_registry'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm
need 6 "$#"; dir "$1"; dir "$2"; file "$4"; file "$5"; [[ $6 == oci://* ]] || die 'Use OCI registry URL'; tmp=$(mktemp -d); trap 'rm -rf -- "$tmp"' EXIT
helm package "$1" --sign --key "$3" --keyring "$4" --destination "$tmp"; shopt -s nullglob; packages=("$tmp"/*.tgz); ((${#packages[@]}==1)) || die 'Expected one chart'; package=${packages[0]}; helm verify "$package" --keyring "$5"; new_path "$2/$(basename "$package")"; new_path "$2/$(basename "$package").prov"; cp -- "$package" "$package.prov" "$2/"; if [[ ${APPLY:-0} == 1 ]]; then helm push "$package" "$6"; else log INFO 'Verified package created; registry push skipped'; fi
