# Enterprise Hybrid Connectivity – Verification Commands

## 1. Local environment verification

Execution location: Repository root, VS Code PowerShell terminal.

| Command | Purpose | Actual result |
|---|---|---|
| `terraform version` | Verify Terraform installation | v1.13.1 – Passed |
| `az version` | Verify Azure CLI installation | v2.80.0 – Passed |
| `git --version` | Verify Git installation | v2.51.0.windows.1 – Passed |
| `terraform fmt -recursive` | Standardise Terraform formatting | locals.tf formatted successfully |
| `git status --short` | Verify Git working directory | Project directories and files detected |

## 2. Terraform configuration verification

Commands:

```powershell
terraform fmt -recursive
terraform fmt -check -recursive
git diff --check
git status --short
```

Expected results:

- All Terraform files are correctly formatted.
- Formatting checks return exit code 0.
- No whitespace errors are reported in tracked changes.
- Git identifies all new and modified project files.


## Network foundation verification

- Terraform formatting: Passed.
- File formatted: terraform/env/prod/prod.tfvars.
- Recursive formatting check: Passed.
- Exit code: 0.
- Git status: Project files detected as untracked.
- Provider-level validation: Pending.
- Infrastructure deployment: Not performed.


Terraform initialization, provider validation, planning and deployment will be performed after the complete infrastructure configuration has been assembled.