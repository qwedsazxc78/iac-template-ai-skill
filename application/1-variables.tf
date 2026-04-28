##################################################################################
# VARIABLES
##################################################################################
variable "WORKSPACE_ENV" {
  description = "Environment name (dev, stg, prd)"
  type        = string
  default     = "dev"
}

variable "project_id" {
	description = "GCP Project ID"
	type = string
	default     = "iac-template-ai-skill-dev"
}

variable "region" {
  description = "GCP Region"
  type  = string
  default     = "asia-east1"
}

variable "cluster_name" {
  description = "GKE cluster name"
  type        = string
  default     = "iac-template-gke-dev"
}

# DEMO: naming convention violation — kebab-case variable name (should be snake_case)
variable "gke-node-machine-type" {
  description = "GKE node machine type override"
  type        = string
  default     = "e2-medium"
}

# Additional mixed-convention example for live demo
variable "NodeCount_Max" {
  description = "Maximum node count override"
  type        = string
  default     = "5"
}
