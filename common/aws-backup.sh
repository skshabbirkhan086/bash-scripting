#!/usr/bin/env bash
# AWS Backup restore helper. Source after common/lib.sh.
backup_restore() {
 local type=$1 recovery=$2 role=$3 metadata=$4 job data status i max
 file "$metadata"; jq -e 'type=="object" and length>0 and all(.[];type=="string")' "$metadata" >/dev/null || die 'Restore metadata must be a nonempty JSON object with string values'
 max=${RESTORE_POLL_ATTEMPTS:-240}; positive "$max"; aws_guard
 job=$(aws backup start-restore-job --recovery-point-arn "$recovery" --iam-role-arn "$role" --resource-type "$type" --metadata "file://$metadata" --query RestoreJobId --output text)
 log INFO "Restore job: $job"
 for ((i=1;i<=max;i++)); do
  data=$(aws backup describe-restore-job --restore-job-id "$job" --output json); status=$(jq -er '.Status' <<< "$data"); log INFO "Restore status: $status"
  case "$status" in COMPLETED) RESTORED_ARN=$(jq -er '.CreatedResourceArn | strings | select(length>0)' <<< "$data"); return 0;; FAILED|ABORTED) jq -r '.StatusMessage//"No status message"' <<< "$data" >&2; die 'Restore failed';; PENDING|RUNNING) sleep 30;; *) die "Unexpected restore state: $status";; esac
 done
 die "Polling timed out; job may still run: $job"
}
