
resource "azurerm_resource_group" "rg" {
  name     = "rg-sas-eksamen2025h1"
  location = var.location
  tags     = var.tags
}

resource "azurerm_storage_account" "sa" {
  name                     = "sasas983450"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = var.storage_account_replication
  tags                     = var.tags
}

resource "azurerm_storage_container" "container" {
  name                  = "eksamencontainer"
  storage_account_id    = azurerm_storage_account.sa.id
  container_access_type = "private"
}
