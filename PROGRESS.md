# PROGRESS — iac-template-ai-skill Auto-Fix

## 修正任務清單

### [x] 任務 1：修正 required_providers 缺少 kubernetes 與 helm 宣告
- **檔案範圍**：`application/0-provider.tf`
- **摘要**：`kubernetes` 和 `helm` provider 有使用但未在 `required_providers` 中宣告，違反 Terraform 最佳實踐，影響版本鎖定與可重現性
- **驗收條件**：
  - `required_providers` 區塊包含 google、kubernetes、helm 三個 provider 並指定版本範圍
  - `terraform init -upgrade` 成功
  - `terraform validate` 通過

### [x] 任務 2：修正 .gitignore 缺少 *.tfvars 排除規則
- **檔案範圍**：`.gitignore`
- **摘要**：目前 .gitignore 未排除 `*.tfvars` 和 `*.tfvars.json`，這些檔案常包含敏感資訊（密碼、API key），為安全風險
- **驗收條件**：
  - .gitignore 包含 `*.tfvars` 和 `*.tfvars.json` 排除規則
  - 與 eye-of-horus 的 .gitignore 安全規則對齊

### [x] 任務 3：README 補充 VPC 網路前置條件與佔位符說明
- **檔案範圍**：`README.md`
- **摘要**：README 的 Prerequisites 未說明需要預先建立 VPC 網路與子網路（含 secondary IP ranges），初學者 `terraform apply` 會失敗。同時需說明 `dev-app.json` 中的值為佔位符
- **驗收條件**：
  - Prerequisites 區段包含 GCP 專案與 VPC/subnet 前置條件
  - 明確說明 `dev-app.json` 中的網路值需替換為實際值

### [x] 任務 4：README Tier 3 範例欄位補齊 3-gke-package.tf
- **檔案範圍**：`README.md`
- **摘要**：Tiered Naming Convention 表格 Tier 3 的 Example 欄位只列了 `3-gke.tf`，缺少 `3-gke-package.tf`
- **驗收條件**：
  - Tier 3 列的 Example 欄位同時包含 `3-gke.tf` 和 `3-gke-package.tf`
