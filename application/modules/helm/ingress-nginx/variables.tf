variable "env" {
  description = "Environment name"
  type        = string
}

variable "name" {
  description = "Helm release name"
  type        = string
  default     = "ingress-nginx"
}

variable "install_version" {
  description = "Helm chart version"
  type        = string
  default     = "4.12.1"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "ingress-nginx"
}
