variable "enable_prometheus" {
  type        = bool
  description = "Enable managed Prometheus workspace."
  default     = true
}

variable "enable_grafana" {
  type        = bool
  description = "Enable managed Grafana workspace."
  default     = true
}

variable "alert_channels" {
  type        = map(string)
  description = "Alert destinations, e.g. Slack webhook, PagerDuty routing key."
}

// Swap for your observability stack (Datadog, Azure Monitor, etc.) if required.
resource "aws_prometheus_workspace" "main" {
  count = var.enable_prometheus ? 1 : 0

  alias = "mlops-platform"
}

resource "aws_grafana_workspace" "main" {
  count = var.enable_grafana ? 1 : 0

  name                       = "mlops-observability"
  authentication_providers   = ["AWS_SSO"]
  role_arn                   = null
  data_sources               = ["PROMETHEUS"]
  notification_destinations  = []
}

resource "aws_ssm_parameter" "alert_channels" {
  name  = "/mlops/observability/alert-channels"
  type  = "String"
  value = jsonencode(var.alert_channels)
}

output "prometheus_endpoint" {
  value       = try(aws_prometheus_workspace.main[0].prometheus_endpoint, null)
  description = "Endpoint for querying the managed Prometheus workspace."
}

output "grafana_endpoint" {
  value       = try(aws_grafana_workspace.main[0].endpoint, null)
  description = "Grafana workspace URL."
}
