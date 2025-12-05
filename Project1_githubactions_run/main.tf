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
  #subscription_id = "a3adf20e-4966-4afb-b717-4de1baae6db1"
}


resource "azurerm_resource_group" "rg-sa2" {
  name     = "sasexample-resources2"
  location = "West Europe"
}
