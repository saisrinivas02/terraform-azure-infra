variable "project" {
  description = "Short project name used in resource names"
  type        = string
  default     = "statusapi"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Owner tag"
  type        = string
  default     = "saisrinivas02"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "centralindia"
}

variable "address_space" {
  description = "VNet CIDR for this environment"
  type        = string
  default     = "10.10.0.0/16"
}

variable "app_sku" {
  description = "App Service plan SKU"
  type        = string
  default     = "B1"
}

variable "log_retention_days" {
  description = "Log Analytics retention in days"
  type        = number
  default     = 30
}

variable "container_image" {
  description = "Container image (without registry host)"
  type        = string
  default     = "saisrinivas02/cicd-pipeline-azure:latest"
}
