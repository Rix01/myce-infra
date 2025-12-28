# 1) Terraform 버전 설정
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 2) AWS Provider 설정
provider "aws" {
  region = "ap-northeast-2"

  default_tags {
    tags = {
      Environment = var.environment  # "dev" → var.environment
      Project     = var.project_name # "myce" → var.project_name
      ManagedBy   = "Terraform"
    }
  }
}

# 3) VPC 모듈 사용
module "vpc" {
  source = "../../modules/vpc"

  project_name       = var.project_name       # "myce" → var.project_name
  environment        = var.environment        # "dev" → var.environment
  vpc_cidr           = var.vpc_cidr           # "10.0.0.0/16" → var.vpc_cidr
  availability_zones = var.availability_zones # [...] → var.availability_zones
  enable_nat_gateway = var.enable_nat_gateway # false → var.enable_nat_gateway
}
