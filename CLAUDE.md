# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

This is a **Terraform + Helm + GKE** beginner template repository (Horus agent), modeled after [eye-of-horus](https://github.com/qwedsazxc78/eye-of-horus) at reduced scope.

## Skills

Install [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) for AI-assisted IaC operations.

## Horus Commands

| Command | Purpose |
|---------|---------|
| `*validate` | Validate Terraform configuration |
| `*full` | Full pipeline check (format, validate, security, versions) |
| `*security` | Security audit (GKE hardening, IAM, Helm) |
| `*upgrade` | Check and upgrade Helm chart versions |
| `*scaffold` | Generate a new Helm module |
| `*cicd` | Analyze and improve CI/CD pipeline |

## Common Commands

```bash
make setup      # Install pre-commit hooks (run once after clone)
make fmt        # Format Terraform files
make validate   # Validate Terraform configuration
make check      # Format + validate (pre-push check)
make plan       # Create Terraform plan
make apply      # Apply Terraform changes
make destroy    # Destroy infrastructure (prompts for confirmation)
```

All `make` targets operate on the `application/` directory via `terraform -chdir=application/`.

## Architecture

### File Layout

All Terraform lives under `application/`. Files use a **tiered numeric prefix** convention:

- `0-provider.tf` - Provider config (google, kubernetes, helm) and required versions
- `1-variables.tf` - Input variables (env, project_id, region, cluster_name)
- `2-main.tf` - Locals; loads env-specific JSON config from `infra/${env}-app.json`
- `3-gke.tf` - GKE cluster and node pool resources
- `3-gke-package.tf` - Helm module orchestration (ingress-nginx, cert-manager)
- `10-outputs.tf` - Outputs (cluster name, endpoint, kubectl command)

### Environment Configuration

Environment-specific values are in JSON files under `application/infra/` (e.g., `dev-app.json`). These define VPC networking, node machine type, and scaling. Loaded via `local.config = jsondecode(file("infra/${local.env}-app.json"))`. To add a new environment (staging/prod), create a matching JSON file and set `WORKSPACE_ENV`.

### Helm Modules

Each Helm chart is a self-contained module under `application/modules/helm/<chart-name>/` containing:
- `main.tf` - Helm release resource with chart source and version
- `variables.tf` - Module inputs (name, install_version, env, namespace)
- `configs-<env>.yaml` - Per-environment Helm values

Current modules: **ingress-nginx** (v4.12.1), **cert-manager** (v1.17.2). Add new charts by creating a module directory following this pattern, then referencing it in `3-gke-package.tf`.

### Provider Versions

- Terraform >= 1.0
- google ~> 6.0 (locked: 6.50.0)
- kubernetes ~> 3.0 (locked: 3.0.1)
- helm ~> 3.0 (locked: 3.1.1)

### Pre-commit Hooks

Configured in `.pre-commit-config.yaml`: `terraform_fmt`, `terraform_validate` (excludes modules dir), YAML check, trailing whitespace, large file check, private key detection.

## Important Notes

- Values in `application/infra/dev-app.json` are **placeholders** - must be replaced with actual GCP VPC/subnet names before `plan`/`apply`.
- GKE cluster has deletion protection **disabled** (dev template).
- The `.terraform/` directory and `.terraform.lock.hcl` are gitignored; run `terraform init` in `application/` after clone.
- No CI/CD pipelines exist yet - use `*cicd` Horus command to scaffold one.
