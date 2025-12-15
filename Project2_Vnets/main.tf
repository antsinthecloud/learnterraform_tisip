# -----------------------
# Resource Groups
# -----------------------
resource "azurerm_resource_group" "network" {
  name     = local.network_rg_name
  location = var.location
  tags     = local.tags
}

# Create Resource Group
resource "azurerm_resource_group" "rg_eksamen" {
  name     = "Saseksamentest"
  location = var.location
}


# -----------------------
# Network Module
# -----------------------
module "network" {
  source          = "./modules/network"
  network_rg_name = local.network_rg_name
  vnets           = var.vnets
  vnet_name_prefix = local.vnet_name
  location        = var.location
  tags            = local.tags
  depends_on = [
    azurerm_resource_group.network
  ]
}