# 150. Controlled service remediation with cooldown and health validation

## Production use case

Check a systemd service and endpoint, serialize remediation, enforce a cooldown and restart only a specifically allowlisted service.

## Prerequisites

- Bash 4.4+ on GNU/Linux (Ubuntu/WSL2 recommended; service operations need systemd).
- Commands: `systemctl curl flock` (plus standard GNU core utilities and the shared library). Install only the tools required by this exercise.
- Use a disposable lab, appropriate permissions, and sample inputs; never test destructive operations against production.

## Usage

From the repository root:

```bash
bash 15-disaster-recovery/150-controlled-self-healing.sh service health_url state_directory [cooldown_seconds=900]
```

Replace illustrative names, paths, IDs, URLs and positional placeholders with your lab values. The arguments shown are the usage contract, not necessarily a literal command to paste. Run `bash 15-disaster-recovery/150-controlled-self-healing.sh --help` for the same signature. Quote paths and values containing spaces.

## How it works

The script loads `common/lib.sh` for strict execution, validation and shared helpers. Review the numbered script before executing. Identify the input validation, main command or API call, output format, and exit condition.

## Validate and practise

Create a disposable service with a health endpoint; set ALLOWED_SERVICE to exact name, APPLY=1 for restart; verify a second failed attempt is blocked by cooldown. Exit nonzero for escalation; no alert webhook is sent automatically.

Run a success case, a deliberately invalid input, and verify exit status with `echo $?`. For operations that modify infrastructure or data, read the source and provide `APPLY=1` only after checking the target. AWS mutations also require `EXPECTED_AWS_ACCOUNT`; Kubernetes mutations require `KUBE_CONTEXT`. See the root README for external authentication, backup metadata, and shared safety conventions.

## Safety and limitations

This is a lab implementation, not a certified production runbook. External APIs, authentication, permissions, installed versions, database consistency and application-specific checks must be validated in your environment. Do not commit credentials, backups, logs, plan files or generated reports.
