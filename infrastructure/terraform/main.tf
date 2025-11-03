// Replace provider blocks with your chosen cloud(s) and version requirements.
terraform {
  required_version = ">= 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "google" {
  project = var.gcp_project
  region  = var.primary_region
}

provider "aws" {
  region = var.primary_region
}

module "network" {
  source = "./modules/network"

  primary_region = var.primary_region
  cidr_ranges    = var.cidr_ranges
}

module "observability" {
  source = "./modules/observability"

  enable_prometheus = true
  enable_grafana    = true
  alert_channels    = var.alert_channels
}

module "ml_platform" {
  source = "./modules/ml-platform"

  kubernetes_version     = var.kubernetes_version
  node_pool_configuration = var.node_pool_configuration
  enable_gpu_pool         = var.enable_gpu_pool
  registries              = var.artifact_registries
}

output "kubernetes_cluster_endpoint" {
  description = "Primary endpoint for the shared ML workload cluster."
  value       = module.ml_platform.cluster_endpoint
}
