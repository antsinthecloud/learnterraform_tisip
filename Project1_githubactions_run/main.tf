
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {

  }
  subscription_id = "a3adf20e-4966-4afb-b717-4de1baae6db1"
}

resource "azurerm_resource_group" "rg_sa2" {
  name     = "sasexample-resources2"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = "sasmsdfdsf234w345rref" # 3-24 chars, lowercase letters and digits only
  resource_group_name      = azurerm_resource_group.rg_sa2.name
  location                 = azurerm_resource_group.rg_sa2.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
