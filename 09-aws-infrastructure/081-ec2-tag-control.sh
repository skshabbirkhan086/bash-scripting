#!/usr/bin/env bash
# 081 — Start or stop tagged EC2 instances
# Usage: 081-ec2-tag-control.sh start_or_stop tag_key tag_value
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='081-ec2-tag-control.sh start_or_stop tag_key tag_value'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 3 "$#"; [[ $2 =~ ^[A-Za-z0-9_.:-]+$ && $3 =~ ^[A-Za-z0-9_.:-]+$ ]] || die 'Use simple exact tag key and value'
case "$1" in start) state=stopped; target=running;; stop) state=running; target=stopped;; *) die "$USAGE";; esac
ids=$(aws ec2 describe-instances --filters "Name=tag:$2,Values=$3" "Name=instance-state-name,Values=$state" --query 'Reservations[].Instances[].InstanceId' --output text); read -r -a selected <<< "${ids//$'\n'/ }"; ((${#selected[@]})) || { log INFO 'No matching instances'; exit 0; }; printf '%s\n' "${selected[@]}"
if [[ ${APPLY:-0} == 1 ]]; then aws_guard; aws ec2 "$1-instances" --instance-ids "${selected[@]}"; aws ec2 wait "instance-$target" --instance-ids "${selected[@]}"; else log INFO 'Preview only'; fi
