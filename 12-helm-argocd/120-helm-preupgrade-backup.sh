#!/usr/bin/env bash
# 120 — Generate a PostgreSQL Helm pre-upgrade backup hook
# Usage: 120-helm-preupgrade-backup.sh output.yaml pvc_name secret_name db_host db_name [postgres_image=postgres:16]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='120-helm-preupgrade-backup.sh output.yaml pvc_name secret_name db_host db_name [postgres_image=postgres:16]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require bash
need 5 "$#"; new_path "$1"; for value in "$2" "$3" "$4" "$5" "${6:-postgres:16}"; do [[ $value =~ ^[A-Za-z0-9_.:/-]+$ ]] || die 'Use simple names'; done
cat > "$1" <<YAML
apiVersion: batch/v1
kind: Job
metadata:
  name: {{ .Release.Name | trunc 40 | trimSuffix "-" }}-preupgrade-backup
  annotations:
    helm.sh/hook: pre-upgrade
    helm.sh/hook-weight: "-5"
    helm.sh/hook-delete-policy: before-hook-creation,hook-succeeded
spec:
  backoffLimit: 1
  activeDeadlineSeconds: 600
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: backup
          image: "${6:-postgres:16}"
          command: ["/bin/sh", "-ec"]
          args:
            - |
              umask 077
              out="/backup/\$(date -u +%Y%m%dT%H%M%S)-\$HOSTNAME.dump"
              pg_dump -Fc -f "\$out.partial"
              pg_restore -l "\$out.partial" >/dev/null
              mv "\$out.partial" "\$out"
          env:
            - name: PGHOST
              value: "$4"
            - name: PGDATABASE
              value: "$5"
            - name: PGUSER
              valueFrom:
                secretKeyRef: {name: "$3", key: username}
            - name: PGPASSWORD
              valueFrom:
                secretKeyRef: {name: "$3", key: password}
          volumeMounts:
            - {name: backup, mountPath: /backup}
      volumes:
        - name: backup
          persistentVolumeClaim: {claimName: "$2"}
YAML
log INFO 'Hook generated; test database restore separately'
