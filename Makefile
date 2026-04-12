.PHONY: help setup fmt validate check plan apply destroy

.DEFAULT_GOAL := help

## help: Show this help message
help:
	@echo "iac-template-ai-skill - Terraform Commands"
	@echo ""
	@echo "Setup:"
	@echo "  make setup       - Install pre-commit hooks"
	@echo ""
	@echo "Validation:"
	@echo "  make fmt         - Format Terraform files"
	@echo "  make validate    - Validate Terraform configuration"
	@echo "  make check       - Format + validate"
	@echo ""
	@echo "Deployment:"
	@echo "  make plan        - Create Terraform plan"
	@echo "  make apply       - Apply Terraform changes"
	@echo "  make destroy     - Destroy infrastructure (with confirmation)"
	@echo ""

## setup: Install pre-commit hooks
setup:
	@echo "Setting up pre-commit hooks..."
	pre-commit install
	@echo "Pre-commit hooks installed!"

## fmt: Format Terraform files
fmt:
	terraform -chdir=application fmt -recursive

## validate: Validate Terraform configuration
validate:
	terraform -chdir=application validate

## check: Format + validate
check: fmt validate

## plan: Create Terraform plan
plan:
	terraform -chdir=application plan

## apply: Apply Terraform changes
apply:
	terraform -chdir=application apply

## destroy: Destroy infrastructure with confirmation
destroy:
	@echo "WARNING: This will destroy all infrastructure!"
	@read -p "Are you sure? (yes/no): " confirm && [ "$$confirm" = "yes" ] || exit 1
	terraform -chdir=application destroy
