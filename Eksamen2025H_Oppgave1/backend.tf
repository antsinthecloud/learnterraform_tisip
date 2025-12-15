# Legg denne backend konfigurasjonen i dine Terraform prosjekter:
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-backend-sas-b"
    storage_account_name = "sasstatebackend19831611b"
    container_name       = "sastfstate1980"
    key                  = "eksamen2025h1.tfstate"
  }
}