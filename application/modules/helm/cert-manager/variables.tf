variable "env" {
  description = "Environment name"
  type        = string
}

variable "name" {
  description = "Helm release name"
  type        = string
  default     = "cert-manager"
}

variable "install_version" {
  description = "Helm chart version"
  type        = string
  default     = "v1.13.0"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "cert-manager"
}
