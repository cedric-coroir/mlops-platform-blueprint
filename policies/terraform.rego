package terraform

// Example guardrails; extend with your organisation's resource policies.

default allow = false

allow {
  input.resource_type == "aws_eks_node_group"
  input.tags.environment == "shared"
  input.labels.workload != "legacy"
}

violation[msg] {
  input.resource_type == "aws_s3_bucket"
  not input.encryption.enabled
  msg = sprintf("Bucket %s must enable encryption", [input.name])
}
