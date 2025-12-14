// Outputs: return maps of created resource IDs keyed by resource key

output "vnet_ids" {
  description = "Map of VNet name => VNet id"
  value       = { for k, v in azurerm_virtual_network.vnet : k => v.id }
}

output "subnet_ids" {
  description = "Map of subnet key (vnet-subnet) => subnet id"
  value       = { for k, v in azurerm_subnet.subnet : k => v.id }
}

