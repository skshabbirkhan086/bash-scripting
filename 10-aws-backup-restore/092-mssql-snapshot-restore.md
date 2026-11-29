# 092. Restore RDS SQL Server snapshot and validate

## Production use case

Restore the entire SQL Server instance to a new private isolated RDS instance, then check its endpoint and engine. This is not a native .bak restore.

## Prerequisites

- Bash 4.4+ on GNU/Linux (Ubuntu/WSL2 recommended; service operations need systemd).
- Commands: `aws` (plus standard GNU core utilities and the shared library). Install only the tools required by this exercise.
- Use a disposable lab, appropriate permissions, and sample inputs; never test destructive operations against production.

## Usage

From the repository root:

```bash
bash 10-aws-backup-restore/092-mssql-snapshot-restore.sh snapshot_identifier new_db_identifier subnet_group security_group_id instance_class
```

Replace illustrative names, paths, IDs, URLs and positional placeholders with your lab values. The arguments shown are the usage contract, not necessarily a literal command to paste. Run `bash 10-aws-backup-restore/092-mssql-snapshot-restore.sh --help` for the same signature. Quote paths and values containing spaces.

## How it works

The script loads `common/lib.sh` for strict execution, validation and shared helpers. Review the numbered script before executing. Identify the input validation, main command or API call, output format, and exit condition.

## Validate and practise

Set APPLY=1 and EXPECTED_AWS_ACCOUNT; choose a supported SQL Server instance class for your engine/edition and Region; use isolated subnet/security group; validate SQL data using sqlcmd with separately configured credentials. Restores are billable.

Run a success case, a deliberately invalid input, and verify exit status with `echo $?`. For operations that modify infrastructure or data, read the source and provide `APPLY=1` only after checking the target. AWS mutations also require `EXPECTED_AWS_ACCOUNT`; Kubernetes mutations require `KUBE_CONTEXT`. See the root README for external authentication, backup metadata, and shared safety conventions.

## Safety and limitations

This is a lab implementation, not a certified production runbook. External APIs, authentication, permissions, installed versions, database consistency and application-specific checks must be validated in your environment. Do not commit credentials, backups, logs, plan files or generated reports.
