# Shared WordPress/WooCommerce reusable Terraform module.
# Cloud-specific providers call this module from their own directories.

variable "project_name" {
  description = "Name prefix applied to all resources"
  type        = string
  default     = "merchandise-wp"
}

variable "environment" {
  description = "Deployment environment (dev / staging / production)"
  type        = string
  default     = "dev"
}

variable "domain_name" {
  description = "Public domain name for the WordPress site"
  type        = string
  default     = "merchandise.amreshkadian.com"
}

variable "db_name" {
  description = "WordPress database name"
  type        = string
  default     = "wordpress"
}

variable "db_username" {
  description = "WordPress database username"
  type        = string
  default     = "wordpress"
}

variable "db_password" {
  description = "WordPress database password (use a secret manager in production)"
  type        = string
  sensitive   = true
}

output "project_name" {
  value = var.project_name
}

output "environment" {
  value = var.environment
}
