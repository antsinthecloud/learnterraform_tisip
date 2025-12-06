terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}



resource "azurerm_resource_group" "rg-sa3" {
  name     = "var.rgname"
  location = "var.location2"
}
