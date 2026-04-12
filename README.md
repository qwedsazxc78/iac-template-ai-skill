# iac-template-ai-skill

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.0-844FBA?style=flat-square&logo=terraform)](https://developer.hashicorp.com/terraform/install)
[![GKE](https://img.shields.io/badge/GKE-Kubernetes-326CE5?style=flat-square&logo=kubernetes)](https://cloud.google.com/kubernetes-engine)
[![Helm](https://img.shields.io/badge/Helm-v3-0F1689?style=flat-square&logo=helm)](https://helm.sh/)
[![LICENSE](https://img.shields.io/badge/LICENSE-MIT-green?style=flat-square)](LICENSE)
[![AI Skill](https://img.shields.io/badge/AI%20Skill-devops--ai--skill-blue?style=flat-square)](https://github.com/qwedsazxc78/devops-ai-skill)

[English](README.md) | [繁體中文](README.zh-TW.md)

A minimal GKE Terraform template for beginners to practice Infrastructure as Code. Mirrors production patterns from [eye-of-horus](https://github.com/qwedsazxc78/eye-of-horus) at a reduced scope.

> Powered by [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) — AI-powered DevOps agents for Claude Code, Codex CLI, and Gemini CLI.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- [gcloud CLI](https://cloud.google.com/sdk/docs/install)
- [pre-commit](https://pre-commit.com/#install)
- [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) (for Horus agent)
- A GCP project with billing enabled
- Pre-created VPC network and subnet with secondary IP ranges for pods and services (or modify `dev-app.json` placeholders to match your network)

> **Note:** The values in `application/infra/dev-app.json` are placeholders. Replace them with your actual GCP VPC network, subnet, and secondary range names before running `terraform apply`.

## Quick Start

```bash
# Clone the repository
git clone <repo-url>
cd iac-template-ai-skill

# Install pre-commit hooks
make setup

# Validate the Terraform configuration
make check

# Explore with Horus agent (requires devops-ai-skill)
# *validate    — validate Terraform config
# *full        — full pipeline check
```

## File Structure

```
application/
├── 0-provider.tf         # Tier 0: Providers and backend
├── 1-variables.tf        # Tier 1: Input variables
├── 2-main.tf             # Tier 2: Locals and config loading
├── 3-gke.tf              # Tier 3: GKE cluster resources
├── 3-gke-package.tf      # Tier 3: Helm package orchestrator
├── 10-outputs.tf         # Tier 10: Outputs
├── infra/
│   └── dev-app.json      # Environment-specific configuration
└── modules/helm/
    ├── ingress-nginx/    # NGINX Ingress Controller
    └── cert-manager/     # TLS Certificate Manager
```

### Tiered Naming Convention

| Tier | Purpose | Example |
|------|---------|---------|
| 0 | Provider and backend configuration | `0-provider.tf` |
| 1 | Input variables | `1-variables.tf` |
| 2 | Locals, data sources, API enablement | `2-main.tf` |
| 3 | Core resources (GKE, Helm packages) | `3-gke.tf`, `3-gke-package.tf` |
| 4-9 | Supporting resources (IAM, networking, storage) | — |
| 10 | Outputs | `10-outputs.tf` |

## Exercises

Practice with the Horus agent from [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill):

1. **Validate** — Run `*validate` to see the validation report
2. **Security audit** — Run `*security` to review findings and fix them
3. **Upgrade Helm** — Run `*upgrade` to check for newer chart versions
4. **Add staging** — Create `infra/stg-app.json` and deploy a second environment
5. **Add a module** — Run `*scaffold` to generate a new Helm module (e.g., `external-dns`)
6. **Set up CI/CD** — Run `*cicd` to generate a CI pipeline

## License

MIT
