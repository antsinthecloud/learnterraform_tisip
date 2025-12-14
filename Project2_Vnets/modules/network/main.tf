// Module: create multiple VNets and their subnets from the `vnets` input

// Build vnets list with computed final_name when a placeholder is used (e.g. "local.vnet_name")
locals {
  vnets_with_name = [
    for idx, v in var.vnets : merge(v, {
      final_name = (contains(["", "local.vnet_name"], trimspace(v.name)) ? format("%s-vnet-%02d", var.vnet_name_prefix, idx + 1) : v.name)
    })
  ]

  // Flatten subnets into a map with unique keys: "<vnet-final-name>-<subnet-name>"
  subnets_flat = {
    for pair in flatten([
      for v in local.vnets_with_name : [
        for s in v.subnets : {
          vname  = v.final_name
          sname  = s.name
          prefix = s.address_prefix
        }
      ]
    ]) : "${pair.vname}-${pair.sname}" => {
      vnet_name      = pair.vname
      name           = pair.sname
      address_prefix = pair.prefix
    }
  }
}

resource "azurerm_virtual_network" "vnet" {
  for_each = { for v in local.vnets_with_name : v.final_name => v }

  name                = each.key
  address_space       = [each.value.address_space]
  location            = var.location
  resource_group_name = var.network_rg_name
  tags                = var.tags
}

resource "azurerm_subnet" "subnet" {
  for_each = local.subnets_flat

  name                 = each.value.name
  resource_group_name  = var.network_rg_name
  virtual_network_name = azurerm_virtual_network.vnet[each.value.vnet_name].name
  address_prefixes     = [each.value.address_prefix]
}

