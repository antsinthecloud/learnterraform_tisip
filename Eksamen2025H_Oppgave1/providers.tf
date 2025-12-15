provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }

  # Automatically register any required providers (in some cases set to no to manually register providers)
  resource_provider_registrations = "all"

  # Optional: specify subscription manually if not using Azure CLI or env vars
  subscription_id = var.subscription_id
  # tenant_id     = var.tenant_id
  # client_id     = var.client_id
  # client_secret = var.client_secret
}
