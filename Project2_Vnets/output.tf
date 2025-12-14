####### Outputs ####

# Map of created VNet IDs (vnet name => id)
output "network_vnet_ids" {
  description = "Map of created VNet IDs (vnet name => id)"
  value       = module.network.vnet_ids
}

# Map of created Subnet IDs (key: "<vnet>-<subnet>" => id)
output "network_subnet_ids" {
  description = "Map of created Subnet IDs"
  value       = module.network.subnet_ids
}

