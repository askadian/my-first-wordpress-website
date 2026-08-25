# GCP deployment for merchandise.amreshkadian.com WordPress / WooCommerce site.
# Resources: VPC, Cloud SQL (MySQL), Cloud Run for WordPress, Cloud Load Balancing, Cloud DNS.
#
# Usage:
#   cd deployment/gcp
#   cp terraform.tfvars.example terraform.tfvars   # fill in secrets
#   terraform init
#   terraform plan
#   terraform apply

terraform {
  required_version = ">= 1.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.gcp_project
  region  = var.gcp_region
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

variable "gcp_project" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  description = "GCP region to deploy into"
  type        = string
  default     = "us-central1"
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

# TODO: Add VPC, Cloud SQL, Cloud Run, Load Balancer, Cloud DNS resources here.
