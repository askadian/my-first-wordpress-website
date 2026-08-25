# AWS deployment for merchandise.amreshkadian.com WordPress / WooCommerce site.
# Resources: VPC, RDS (MySQL), ECS Fargate for WordPress, ALB, ACM certificate.
#
# Usage:
#   cd deployment/aws
#   cp terraform.tfvars.example terraform.tfvars   # fill in secrets
#   terraform init
#   terraform plan
#   terraform apply

terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "wordpress" {
  source       = "../modules/wordpress"
  project_name = var.project_name
  environment  = var.environment
  domain_name  = var.domain_name
  db_name      = var.db_name
  db_username  = var.db_username
  db_password  = var.db_password
}

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "merchandise-wp"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "domain_name" {
  type    = string
  default = "merchandise.amreshkadian.com"
}

variable "db_name" {
  type    = string
  default = "wordpress"
}

variable "db_username" {
  type    = string
  default = "wordpress"
}

variable "db_password" {
  type      = string
  sensitive = true
}

# TODO: Add VPC, RDS, ECS, ALB, Route53, ACM resources here.
