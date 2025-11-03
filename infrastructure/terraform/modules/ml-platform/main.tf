variable "kubernetes_version" {
  type        = string
  description = "Kubernetes control plane version."
}

variable "node_pool_configuration" {
  type        = map(any)
  description = "Node group definitions keyed by workload."
}

variable "enable_gpu_pool" {
  type        = bool
  description = "Creates a GPU-optimised node group for training/inference."
  default     = true
}

variable "registries" {
  type        = map(string)
  description = "Container and model registry references."
}

// Replace IAM role ARNs with organisation-specific values.
resource "aws_eks_cluster" "main" {
  name     = "mlops-shared"
  version  = var.kubernetes_version
  role_arn = "arn:aws:iam::123456789012:role/mlops-eks-role" # placeholder; inject actual control plane role

  vpc_config {
    subnet_ids = var.node_pool_configuration["subnet_ids"]
  }
}

resource "aws_eks_node_group" "general" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "general"
  node_role_arn   = "arn:aws:iam::123456789012:role/mlops-eks-node-role" # replace with node instance role
  subnet_ids      = var.node_pool_configuration["general"]["subnet_ids"]
  scaling_config {
    desired_size = 3
    min_size     = 2
    max_size     = 6
  }
  instance_types = ["m6i.xlarge"]
}

resource "aws_eks_node_group" "gpu" {
  count          = var.enable_gpu_pool ? 1 : 0
  cluster_name   = aws_eks_cluster.main.name
  node_group_name = "gpu"
  node_role_arn  = "arn:aws:iam::123456789012:role/mlops-eks-node-role"
  subnet_ids     = var.node_pool_configuration["gpu"]["subnet_ids"]
  scaling_config {
    desired_size = 2
    min_size     = 0
    max_size     = 4
  }
  instance_types = ["g5.2xlarge"]
  labels = {
    workload = "gpu"
  }
  taints = [{
    key    = "workload"
    value  = "gpu"
    effect = "NO_SCHEDULE"
  }]
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.main.endpoint
  description = "EKS control plane endpoint."
}

output "cluster_certificate" {
  value       = aws_eks_cluster.main.certificate_authority[0].data
  description = "Certificate authority data for kubeconfig."
}
