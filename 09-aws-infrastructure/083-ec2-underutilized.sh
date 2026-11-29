#!/usr/bin/env bash
# 083 — Report stopped and low CPU EC2 instances
# Usage: 083-ec2-underutilized.sh [days=7] [cpu_threshold=5]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='083-ec2-underutilized.sh [days=7] [cpu_threshold=5]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
days=${1:-7}; positive "$days"; ((days<=14)) || die 'Use <=14 days'; limit=${2:-5}; percent "$limit"; end=$(date -u +%FT%TZ); start=$(date -u -d "$days days ago" +%FT%TZ)
instances=$(aws ec2 describe-instances --filters Name=instance-state-name,Values=running,stopped --output json | jq -r '.Reservations[].Instances[]|[.InstanceId,.State.Name]|@tsv'); printf 'instance\tstate\tmean_daily_cpu\tassessment\n'
while IFS=$'\t' read -r id state; do [[ -n $id ]] || continue; if [[ $state == stopped ]]; then printf '%s\t%s\tNA\treview\n' "$id" "$state"; continue; fi
 avg=$(aws cloudwatch get-metric-statistics --namespace AWS/EC2 --metric-name CPUUtilization --dimensions "Name=InstanceId,Value=$id" --start-time "$start" --end-time "$end" --period 86400 --statistics Average --output json | jq -r 'if (.Datapoints|length)==0 then "NA" else ([.Datapoints[].Average]|add/length) end'); assessment=$(awk -v a="$avg" -v l="$limit" 'BEGIN{print a=="NA"?"no-data":(a<l?"review":"normal")}'); printf '%s\t%s\t%s\t%s\n' "$id" "$state" "$avg" "$assessment"
done <<< "$instances"
