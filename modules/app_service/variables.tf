variable "name_prefix" {
  description = "Prefix used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, prod)"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group to deploy into"
  type        = string
}

variable "sku_name" {
  description = "App Service plan SKU, e.g. B1 for dev, P1v3 for prod"
  type        = string
  default     = "B1"
}

variable "always_on" {
  description = "Keep the app loaded (not available on Free tier)"
  type        = bool
  default     = true
}

variable "subnet_id" {
  description = "Subnet for VNet integration"
  type        = string
}

variable "container_image" {
  description = "Image name and tag in GHCR, e.g. saisrinivas02/cicd-pipeline-azure:latest"
  type        = string
}

variable "app_insights_connection_string" {
  description = "Application Insights connection string"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}
