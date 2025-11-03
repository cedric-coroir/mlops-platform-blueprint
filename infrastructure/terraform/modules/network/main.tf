variable "primary_region" {
  description = "Primary region for networking resources."
  type        = string
}

variable "cidr_ranges" {
  description = "Map of CIDR ranges for the VPC/VNet and subnets."
  type        = map(string)
}

// Substitute AWS resources if deploying to another cloud provider.
resource "aws_vpc" "this" {
  cidr_block           = lookup(var.cidr_ranges, "vpc", "10.0.0.0/16")
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "mlops-shared-vpc"
    Environment = "shared"
  }
}

resource "aws_subnet" "workload" {
  for_each = {
    control   = lookup(var.cidr_ranges, "control", "10.0.0.0/24")
    infer     = lookup(var.cidr_ranges, "infer", "10.0.1.0/24")
    data      = lookup(var.cidr_ranges, "data", "10.0.2.0/24")
  }

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = "${var.primary_region}a" // adjust for multi-AZ deployments

  tags = {
    Name        = "mlops-${each.key}"
    Environment = "shared"
  }
}

output "vpc_id" {
  value       = aws_vpc.this.id
  description = "Identifier for the shared MLOps VPC."
}

output "subnets" {
  value = {
    for name, subnet in aws_subnet.workload : name => subnet.id
  }
  description = "Subnet identifiers organised by workload type."
}
