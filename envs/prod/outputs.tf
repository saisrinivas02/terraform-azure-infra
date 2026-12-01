output "resource_group_name" {
  description = "Resource group for this environment"
  value       = azurerm_resource_group.this.name
}

output "app_url" {
  description = "Public URL of the web app"
  value       = "https://${module.app_service.default_hostname}"
}
