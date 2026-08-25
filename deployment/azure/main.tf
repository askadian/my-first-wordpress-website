# Azure deployment for merchandise.amreshkadian.com WordPress / WooCommerce site.
# Resources: Resource Group, Azure Database for MySQL, Azure Container Apps, App Gateway, DNS Zone.
#
# Usage:
#   cd deployment/azure
#   cp terraform.tfvars.example terraform.tfvars   # fill in secrets
#   terraform init
#   terraform plan
#   terraform apply

terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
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

variable "azure_location" {
  description = "Azure region to deploy into"
  type        = string
  default     = "East US"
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

# TODO: Add Resource Group, Azure MySQL, Container Apps, App Gateway, DNS Zone resources here.
