# 046. Validate JSON and YAML syntax

## Production use case

Check JSON syntax and YAML parseability using Mike Farah yq v4; no schema validation is implied.

## Prerequisites

- Bash 4.4+ on GNU/Linux (Ubuntu/WSL2 recommended; service operations need systemd).
- Commands: `jq yq` (plus standard GNU core utilities and the shared library). Install only the tools required by this exercise.
- Use a disposable lab, appropriate permissions, and sample inputs; never test destructive operations against production.

## Usage

From the repository root:

```bash
bash 05-application-management/046-validate-config.sh configuration_file [file ...]
```

Replace illustrative names, paths, IDs, URLs and positional placeholders with your lab values. The arguments shown are the usage contract, not necessarily a literal command to paste. Run `bash 05-application-management/046-validate-config.sh --help` for the same signature. Quote paths and values containing spaces.

## How it works

The script loads `common/lib.sh` for strict execution, validation and shared helpers. Review the numbered script before executing. Identify the input validation, main command or API call, output format, and exit condition.

## Validate and practise

Create valid and invalid YAML/JSON; malformed files must return nonzero.

Run a success case, a deliberately invalid input, and verify exit status with `echo $?`. For operations that modify infrastructure or data, read the source and provide `APPLY=1` only after checking the target. AWS mutations also require `EXPECTED_AWS_ACCOUNT`; Kubernetes mutations require `KUBE_CONTEXT`. See the root README for external authentication, backup metadata, and shared safety conventions.

## Safety and limitations

This is a lab implementation, not a certified production runbook. External APIs, authentication, permissions, installed versions, database consistency and application-specific checks must be validated in your environment. Do not commit credentials, backups, logs, plan files or generated reports.
