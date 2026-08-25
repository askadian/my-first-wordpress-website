# Oracle Cloud (OCI) deployment for merchandise.amreshkadian.com WordPress / WooCommerce site.
# Resources: VCN, MySQL Database Service, Container Instances, Load Balancer, DNS Zone.
#
# Usage:
#   cd deployment/oracle
#   cp terraform.tfvars.example terraform.tfvars   # fill in secrets
#   terraform init
#   terraform plan
#   terraform apply

terraform {
  required_version = ">= 1.5"
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 5.0"
    }
  }
}

provider "oci" {
  region = var.oci_region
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

variable "oci_region" {
  description = "OCI region to deploy into"
  type        = string
  default     = "us-ashburn-1"
}

variable "tenancy_ocid" {
  description = "OCI tenancy OCID"
  type        = string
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

# TODO: Add VCN, MySQL Database Service, Container Instances, Load Balancer, DNS resources here.
