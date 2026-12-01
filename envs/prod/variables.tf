variable "project" {
  description = "Short project name used in resource names"
  type        = string
  default     = "statusapi"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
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
  default     = "10.20.0.0/16"
}

variable "app_sku" {
  description = "App Service plan SKU"
  type        = string
  default     = "P1v3"
}

variable "log_retention_days" {
  description = "Log Analytics retention in days"
  type        = number
  default     = 90
}

variable "container_image" {
  description = "Container image (without registry host)"
  type        = string
  default     = "saisrinivas02/cicd-pipeline-azure:latest"
}
