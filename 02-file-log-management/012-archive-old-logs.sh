#!/usr/bin/env bash
# 012 — Archive old application logs
# Usage: 012-archive-old-logs.sh log_directory archive.tar.gz [days=7]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='012-archive-old-logs.sh log_directory archive.tar.gz [days=7]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find tar realpath
need 2 "$#"; target=$(cleanup_dir "$1"); out=$(realpath -m -- "$2"); new_path "$out"; days=${3:-7}; positive "$days"
[[ $out != "$target/"* ]] || die 'Archive must be outside source directory'
list=$(mktemp); trap 'rm -f -- "$list"' EXIT
(cd "$target" && find . -xdev -type f -name '*.log' -mtime "+$days" -print0) > "$list"
[[ -s $list ]] || die 'No expired logs'
tar -C "$target" --null -T "$list" -czf "$out"
tar -tzf "$out"; log INFO 'Archive readable; originals preserved'
