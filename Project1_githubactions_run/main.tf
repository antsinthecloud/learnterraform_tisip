terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}



resource "azurerm_resource_group" "rg-sa2" {
  name     = "sasexample-resources2"
  location = "West Europe"
}
