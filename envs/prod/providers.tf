terraform {
  required_version = ">= 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Remote state in Azure Storage with state locking (blob lease).
  # Create the storage account once with scripts/bootstrap-backend.sh, then:
  #   terraform init -backend-config=backend.hcl
  backend "azurerm" {
    key = "prod/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
