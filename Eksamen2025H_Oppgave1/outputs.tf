output "resource_group_name" {
  value       = azurerm_resource_group.rg.name
  description = "Name of the created resource group"
}

output "storage_account_name" {
  value       = azurerm_storage_account.sa.name
  description = "Name of the created storage account"
}

output "storage_account_blob_endpoint" {
  value       = azurerm_storage_account.sa.primary_blob_endpoint
  description = "Primary blob endpoint for the storage account"
}

output "container_url" {
  value       = "${azurerm_storage_account.sa.primary_blob_endpoint}${azurerm_storage_container.container.name}"
  description = "URL to the private container"
}
