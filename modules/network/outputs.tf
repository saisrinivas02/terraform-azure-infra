output "vnet_id" {
  description = "ID of the virtual network"
  value       = azurerm_virtual_network.this.id
}

output "app_subnet_id" {
  description = "ID of the subnet delegated to App Service"
  value       = azurerm_subnet.app.id
}
