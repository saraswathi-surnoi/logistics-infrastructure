terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.15.0"
    }
  }
  backend "s3" {
    bucket       = "logistics-mot-dev-database-testing"
    key          = "rds"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "ap-south-1"
  default_tags {
    tags = {
      Project     = "logistics-mot-rds"
      Environment = terraform.workspace
      ManagedBy   = "Terraform"
      Owner       = "DevOpsTeam"
    }
  }
}