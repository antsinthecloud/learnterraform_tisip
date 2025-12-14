####### Variables ####
# `vnets` is a list of virtual network definitions. Each element contains the VNet
# name, address space and a list of subnets (name + address_prefix).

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

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources"
}

variable "network_rg_name" {
  description = "Name of the resource group to deploy network resources into"
  type        = string
}

variable "location" {
  type        = string
  description = "The Azure region to deploy to"
}

variable "vnet_name_prefix" {
  description = "Optional prefix to use for VNets when the vnet entry does not supply a name or uses placeholder 'local.vnet_name'"
  type        = string
  default     = ""
}

