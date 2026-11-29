# 049. Symlink-based release deployment and rollback

## Production use case

Switch an application release symlink, restart service and restore previous release if health check fails.

## Prerequisites

- Bash 4.4+ on GNU/Linux (Ubuntu/WSL2 recommended; service operations need systemd).
- Commands: `systemctl curl realpath` (plus standard GNU core utilities and the shared library). Install only the tools required by this exercise.
- Use a disposable lab, appropriate permissions, and sample inputs; never test destructive operations against production.

## Usage

From the repository root:

```bash
bash 05-application-management/049-symlink-deploy-rollback.sh current_symlink new_release_directory service health_url
```

Replace illustrative names, paths, IDs, URLs and positional placeholders with your lab values. The arguments shown are the usage contract, not necessarily a literal command to paste. Run `bash 05-application-management/049-symlink-deploy-rollback.sh --help` for the same signature. Quote paths and values containing spaces.

## How it works

The script loads `common/lib.sh` for strict execution, validation and shared helpers. Review the numbered script before executing. Identify the input validation, main command or API call, output format, and exit condition.

## Validate and practise

Prepare two immutable release directories on same host and a service reading current symlink; APPLY=1; simulate unhealthy release.

Run a success case, a deliberately invalid input, and verify exit status with `echo $?`. For operations that modify infrastructure or data, read the source and provide `APPLY=1` only after checking the target. AWS mutations also require `EXPECTED_AWS_ACCOUNT`; Kubernetes mutations require `KUBE_CONTEXT`. See the root README for external authentication, backup metadata, and shared safety conventions.

## Safety and limitations

This is a lab implementation, not a certified production runbook. External APIs, authentication, permissions, installed versions, database consistency and application-specific checks must be validated in your environment. Do not commit credentials, backups, logs, plan files or generated reports.
