#!/usr/bin/env bash
# 051 — Clone multiple Git repositories
# Usage: 051-bulk-clone.sh urls.txt destination_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='051-bulk-clone.sh urls.txt destination_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git
need 2 "$#"; file "$1"; dir "$2"
while IFS= read -r url || [[ -n $url ]]; do
 [[ -z $url || $url == \#* ]] && continue; name=${url##*/}; name=${name%.git}; [[ $name =~ ^[A-Za-z0-9_.-]+$ && $name != . && $name != .. ]] || die 'Invalid repository name'
 if [[ -e $2/$name ]]; then log INFO "Skipping $name"; else git clone -- "$url" "$2/$name"; fi
done < "$1"
