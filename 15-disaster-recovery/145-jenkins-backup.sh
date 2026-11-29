#!/usr/bin/env bash
# 145 — Back up a stopped Jenkins controller home
# Usage: 145-jenkins-backup.sh jenkins_home archive.tar.gz [systemd_service=jenkins]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='145-jenkins-backup.sh jenkins_home archive.tar.gz [systemd_service=jenkins]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl tar sha256sum
need 2 "$#"; dir "$1"; src=$(realpath -- "$1"); out=$(realpath -m -- "$2"); new_path "$out"; new_path "$out.sha256"; [[ $out != "$src/"* ]] || die 'Archive must be outside Jenkins home'; [[ -f $src/config.xml ]] || die 'Not a Jenkins home'; status=$(systemctl show "${3:-jenkins}" -p ActiveState --value); [[ $status == inactive || $status == failed ]] || die 'Stop Jenkins first'; [[ ${JENKINS_QUIESCED:-0} == 1 ]] || die 'Confirm all writers stopped with JENKINS_QUIESCED=1'; tar -C "$src" -czf "$out" .; tar -tzf "$out" >/dev/null; sha256sum -- "$out" > "$out.sha256"; sha256sum -c "$out.sha256"
