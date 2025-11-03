variable "primary_region" {
  description = "Primary cloud region for shared services."
  type        = string
}

variable "cidr_ranges" {
  description = "CIDR ranges used to create VPC/VNet networking."
  type        = map(string)
}

variable "alert_channels" {
  description = "Alert channel configuration (Slack, Teams, PagerDuty)."
  type        = map(string)
  default     = {}
}

variable "kubernetes_version" {
  description = "Baseline Kubernetes version for the ML workload cluster."
  type        = string
  default     = "1.29"
}

variable "node_pool_configuration" {
  description = "Map of node pool settings (size, taints, labels) per workload."
  type        = map(any)
}

variable "enable_gpu_pool" {
  description = "Toggle to deploy GPU-ready node pool."
  type        = bool
  default     = true
}

variable "artifact_registries" {
  description = "Container and model registry configuration."
  type        = map(string)
}

variable "gcp_project" {
  description = "Optional GCP project identifier when deploying multi-cloud."
  type        = string
  default     = ""
}
