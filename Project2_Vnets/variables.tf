variable "vnets" {
  description = "List of virtual networks and their subnets to create"
  type = list(object({
    name          = string
    address_space = string
    subnets = list(object({
      name           = string
      address_prefix = string
    }))
  }))
}
# -----------------------
# Global user inputs
# -----------------------

variable "subscription_id" {
  type        = string
  description = "Azure subscription to deploy into"
  default = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "NorwayEast"
}

variable "rg_name" {
  type        = string
  description = "Navn på Resource Group"
}

variable "location2" {
  type        = string
  description = "az region"
}

variable "instance" {
  description = "Deployment instance identifier"
  type        = string
  default     = "01"
}

# Navn på kunde / Name on customer
variable "environment" {
  description = "Who owns the environment"
  type        = string
  default     = "Kunde 1 "
}

# -----------------------
# Network optional inputs
# -----------------------

variable "VNetaddress" {
  description = "VNet address space"
  type        = list(string)
  default     = ["10.1.0.0/16"]
}

variable "subnetadresse" {
  description = "Subnet address prefix"
  type        = string
  default     = "10.1.1.0/24"
}


variable "subnets_names" {
  type    = list(string)
  default = ["subnet-1", "subnet-2", "subnet-3"]
}

variable "vnet_names" {
 type    = list(string)
  default = ["01", "02"]
}
# tagger og variabler for eierskap og kostsenter
variable "owner" {
  description = "Owner of the resources"
  type        = string
  default     = "IT selskapet AS driftsteam"
}
variable "costcenter" {
  description = "Cost center for billing"
  type        = string
  default     = "1234"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "Vnet i Azure med gjenbrukbar code"

}

