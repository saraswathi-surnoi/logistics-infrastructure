terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.15.0"
    }
  }
  backend "s3" {
    bucket       = "logistics-mot-ci"
    key          = "ci"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "ap-south-1"
  default_tags {
    tags = {
      Project     = "logistics-mot"
      Environment = "jenkins"
      ManagedBy   = "Terraform"
      Owner       = "DevOpsTeam"
    }
  }
}