# iac-template-ai-skill

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.0-844FBA?style=flat-square&logo=terraform)](https://developer.hashicorp.com/terraform/install)
[![GKE](https://img.shields.io/badge/GKE-Kubernetes-326CE5?style=flat-square&logo=kubernetes)](https://cloud.google.com/kubernetes-engine)
[![Helm](https://img.shields.io/badge/Helm-v3-0F1689?style=flat-square&logo=helm)](https://helm.sh/)
[![LICENSE](https://img.shields.io/badge/LICENSE-MIT-green?style=flat-square)](LICENSE)
[![MODULES](https://img.shields.io/badge/MODULES-2-orange?style=flat-square)](#helm-模組)
[![EXERCISES](https://img.shields.io/badge/EXERCISES-6-blueviolet?style=flat-square)](#練習題)
[![AGENT](https://img.shields.io/badge/AGENT-Horus-critical?style=flat-square)](https://github.com/qwedsazxc78/devops-ai-skill)
[![AI Skill](https://img.shields.io/badge/AI%20Skill-devops--ai--skill-blue?style=flat-square)](https://github.com/qwedsazxc78/devops-ai-skill)

> 一個精簡的 GKE Terraform 初學者範本 — 由 [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) 的 **Horus 代理**驅動，支援 **Claude Code**、**OpenAI Codex CLI**、**Google Gemini CLI** 及 **Google Antigravity**。

🚀 [快速開始](#快速開始) · 📦 [安裝](#安裝) · 📂 [檔案結構](#檔案結構) · 🏗️ [Helm 模組](#helm-模組) · 📝 [練習題](#練習題) · 🔧 [Horus 指令](#horus-指令) · 🌐 [GitHub Repo](https://github.com/qwedsazxc78/iac-template-ai-skill)

[English](README.md) | [繁體中文](README.zh-TW.md)

---

## 前置需求

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- [gcloud CLI](https://cloud.google.com/sdk/docs/install)
- [pre-commit](https://pre-commit.com/#install)
- [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill)（Horus 代理）
- 已啟用計費的 GCP 專案
- 預先建立的 VPC 網路與子網路，並設定好 Pod 與 Service 的次要 IP 範圍（或修改 `dev-app.json` 中的預設值以符合您的網路配置）

> **注意：** `application/infra/dev-app.json` 中的值為預設範例。請在執行 `terraform apply` 前，替換為您實際的 GCP VPC 網路、子網路及次要範圍名稱。

## 安裝

安裝 [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) 以啟用 Horus 代理與本範本所使用的 `*` 指令。

### 全域安裝（推薦）

只需安裝一次，即可在所有專案中使用：

```bash
git clone https://github.com/qwedsazxc78/devops-ai-skill.git
cd devops-ai-skill
bash scripts/install-global.sh          # 自動偵測已安裝的 CLI
```

自動偵測 **Claude Code** / **OpenAI Codex CLI** / **Google Gemini CLI** / **Google Antigravity** 並安裝至全域設定路徑。

<details>
<summary><strong>全域安裝選項</strong></summary>

```bash
bash scripts/install-global.sh --all            # 強制安裝所有平台
bash scripts/install-global.sh --claude         # 僅安裝 Claude Code
bash scripts/install-global.sh --codex          # 僅安裝 Codex CLI
bash scripts/install-global.sh --gemini         # 僅安裝 Gemini CLI
bash scripts/install-global.sh --antigravity    # 僅安裝 Antigravity
bash scripts/install-global.sh --status         # 檢查安裝狀態
bash scripts/install-global.sh --uninstall      # 移除全域安裝
```

</details>

<details>
<summary><strong>Marketplace（僅限 Claude Code）</strong></summary>

```bash
/plugin marketplace add qwedsazxc78/devops-ai-skill
/plugin install devops@devops-ai-skill
```

</details>

<details>
<summary><strong>跨平台（npx skills）— 僅 Skills</strong></summary>

```bash
# 自動偵測已安裝的 AI 代理並對應安裝 skills
npx skills add qwedsazxc78/devops-ai-skill

# 更新
npx skills update
```

</details>

> 完整安裝說明與單一專案安裝方式請參考 [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill)。

## 快速開始

```bash
# 複製儲存庫
git clone <repo-url>
cd iac-template-ai-skill

# 安裝 pre-commit hooks
make setup

# 驗證 Terraform 設定
make check

# 使用 Horus 代理探索（需安裝 devops-ai-skill）
# *validate    — 驗證 Terraform 設定
# *full        — 完整流程檢查
```

## Horus 指令

| 指令 | 用途 |
|------|------|
| `*validate` | 驗證 Terraform 設定 |
| `*full` | 完整流程檢查（格式化、驗證、安全性、版本） |
| `*security` | 安全性稽核（GKE 強化、IAM、Helm） |
| `*upgrade` | 檢查並升級 Helm chart 版本 |
| `*scaffold` | 產生新的 Helm 模組 |
| `*cicd` | 分析並改善 CI/CD pipeline |

## 檔案結構

```
application/
├── 0-provider.tf         # 第 0 層：Provider 與 backend
├── 1-variables.tf        # 第 1 層：輸入變數
├── 2-main.tf             # 第 2 層：Locals 與設定載入
├── 3-gke.tf              # 第 3 層：GKE 叢集資源
├── 3-gke-package.tf      # 第 3 層：Helm 套件編排
├── 10-outputs.tf         # 第 10 層：輸出
├── infra/
│   └── dev-app.json      # 環境專屬設定
└── modules/helm/
    ├── ingress-nginx/    # NGINX Ingress Controller
    └── cert-manager/     # TLS 憑證管理
```

### 分層命名慣例

| 層級 | 用途 | 範例 |
|------|------|------|
| 0 | Provider 與 backend 設定 | `0-provider.tf` |
| 1 | 輸入變數 | `1-variables.tf` |
| 2 | Locals、資料來源、API 啟用 | `2-main.tf` |
| 3 | 核心資源（GKE、Helm 套件） | `3-gke.tf`、`3-gke-package.tf` |
| 4-9 | 輔助資源（IAM、網路、儲存） | — |
| 10 | 輸出 | `10-outputs.tf` |

## Helm 模組

| 模組 | 版本 | 說明 |
|------|------|------|
| [ingress-nginx](application/modules/helm/ingress-nginx/) | v4.12.1 | NGINX Ingress Controller |
| [cert-manager](application/modules/helm/cert-manager/) | v1.17.2 | TLS 憑證管理 |

## 練習題

搭配 [devops-ai-skill](https://github.com/qwedsazxc78/devops-ai-skill) 的 Horus 代理進行練習：

1. **驗證** — 執行 `*validate` 查看驗證報告
2. **安全性稽核** — 執行 `*security` 檢視發現項目並修正
3. **升級 Helm** — 執行 `*upgrade` 檢查是否有更新版本的 Chart
4. **新增 staging 環境** — 建立 `infra/stg-app.json` 並部署第二個環境
5. **新增模組** — 執行 `*scaffold` 產生新的 Helm 模組（例如 `external-dns`）
6. **設定 CI/CD** — 執行 `*cicd` 產生 CI pipeline

## 授權條款

MIT
