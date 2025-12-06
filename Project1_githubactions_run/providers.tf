provider "azurerm" {
  features {}
  # Valgfritt: Bruk dette hvis du ikke bruker Azure CLI eller miljøvariabler
  subscription_id = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70"
  # tenant_id       = var.tenant_id
  # client_id       = var.client_id
  # client_secret   = var.client_secret

  # Valgfritt: Hvis du ikke har rettigheter til å registrere ressursprovidere
  # resource_provider_registrations = "none"
}
