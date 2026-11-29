#!/usr/bin/env bash
# Verify repository inventory, executable bits, Bash syntax and help paths.
set -Eeuo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"
shopt -s nullglob
scripts=([0-9]*-*/*.sh)
((${#scripts[@]}==150)) || { echo "Expected 150 scripts, got ${#scripts[@]}"; exit 1; }
for ((i=1;i<=150;i++)); do
  printf -v id '%03d' "$i"
  matches=([0-9]*-*/"$id"-*.sh)
  ((${#matches[@]}==1)) || { echo "Expected one script for $id"; exit 1; }
  p=${matches[0]}
  [[ -x $p && -f ${p%.sh}.md ]] || { echo "Missing guide or executable bit: $p"; exit 1; }
  bash -n "$p"
  bash "$p" --help >/dev/null
 done
for p in common/*.sh tests/*.sh; do bash -n "$p"; done
printf 'PASS: 150 unique numbered executable scripts, 150 guides, 150 syntax and help checks, shared/test syntax.\n'
