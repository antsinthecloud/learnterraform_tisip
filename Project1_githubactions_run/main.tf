terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}




# Variant A (anbefalt): rg_name + location
resource "azurerm_resource_group" "rg_sa4" {
  name     = var.rg_name
  location = var.location
}

