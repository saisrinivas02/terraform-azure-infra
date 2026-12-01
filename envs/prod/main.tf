locals {
  name_prefix = "${var.project}-${var.environment}"
  tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
    owner       = var.owner
  }
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.name_prefix}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source              = "../../modules/network"
  name_prefix         = local.name_prefix
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = var.address_space
  tags                = local.tags
}

module "monitoring" {
  source              = "../../modules/monitoring"
  name_prefix         = local.name_prefix
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  retention_in_days   = var.log_retention_days
  tags                = local.tags
}

module "app_service" {
  source                         = "../../modules/app_service"
  name_prefix                    = local.name_prefix
  environment                    = var.environment
  location                       = var.location
  resource_group_name            = azurerm_resource_group.this.name
  sku_name                       = var.app_sku
  subnet_id                      = module.network.app_subnet_id
  container_image                = var.container_image
  app_insights_connection_string = module.monitoring.app_insights_connection_string
  tags                           = local.tags
}
