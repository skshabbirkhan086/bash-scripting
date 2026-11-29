# 120. Generate a PostgreSQL Helm pre-upgrade backup hook

## Production use case

Generate a pre-upgrade hook Job that performs pg_dump to a persistent volume and verifies archive readability before Helm proceeds.

## Prerequisites

- Bash 4.4+ on GNU/Linux (Ubuntu/WSL2 recommended; service operations need systemd).
- Commands: `bash` (plus standard GNU core utilities and the shared library). Install only the tools required by this exercise.
- Use a disposable lab, appropriate permissions, and sample inputs; never test destructive operations against production.

## Usage

From the repository root:

```bash
bash 12-helm-argocd/120-helm-preupgrade-backup.sh output.yaml pvc_name secret_name db_host db_name [postgres_image=postgres:16]
```

Replace illustrative names, paths, IDs, URLs and positional placeholders with your lab values. The arguments shown are the usage contract, not necessarily a literal command to paste. Run `bash 12-helm-argocd/120-helm-preupgrade-backup.sh --help` for the same signature. Quote paths and values containing spaces.

## How it works

The script loads `common/lib.sh` for strict execution, validation and shared helpers. Review the numbered script before executing. Identify the input validation, main command or API call, output format, and exit condition.

## Validate and practise

Create a chart, existing PVC and Kubernetes Secret with username/password keys. Generate file under templates, run helm lint/template, then upgrade lab release. Match pg_dump major to database and use trusted image. No deployment by this script.

Run a success case, a deliberately invalid input, and verify exit status with `echo $?`. For operations that modify infrastructure or data, read the source and provide `APPLY=1` only after checking the target. AWS mutations also require `EXPECTED_AWS_ACCOUNT`; Kubernetes mutations require `KUBE_CONTEXT`. See the root README for external authentication, backup metadata, and shared safety conventions.

## Safety and limitations

This is a lab implementation, not a certified production runbook. External APIs, authentication, permissions, installed versions, database consistency and application-specific checks must be validated in your environment. Do not commit credentials, backups, logs, plan files or generated reports.
