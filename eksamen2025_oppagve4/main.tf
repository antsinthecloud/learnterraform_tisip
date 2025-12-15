###########TF-kode##########

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.39.0"
    }
  }
}

provider "azurerm" {
  subscription_id = var.subscription_id
  features {}
}


# Resource group for dev
resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
  tags = local.tags
}

# Virtual network
resource "azurerm_virtual_network" "vnet" {
  name                = local.vnet_name
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = local.rg_name
}

# Subnet 1
resource "azurerm_subnet" "subnet1" {
  name                 = "subnet1"
  resource_group_name  = local.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}


# Subnet 2
resource "azurerm_subnet" "subnet2" {
  name                 = "subnet2"
  resource_group_name  = local.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}

############################
# Variabler for gjenbruk variables.tf
############################
variable "location" {
  description = "Azure region for ressursene."
  type        = string
  default     = "westeurope"
}

variable "owner" {
  description = "Eier/ansvarlig for ressursene."
  type        = string
  default     = "sas"
}
variable "rg_name" {
  type = string
  default = "rg-myproject-dev"
}
variable "environment" {
  type = string
  default = "dev"
}

variable "subscription_id" {
  type        = string
  description = "Azure subscription to deploy into"
  default = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70"
}



########################
# Navngiving og tags locals.tf
########################
locals {
 rg_name   = "rg-${var.location}-${var.environment}"
  vnet_name = "vnet-${var.location}-${var.environment}"
  tags = {
    environment    = var.environment
    owner          = var.owner
    deployed_by = "Terraform"
  }
}