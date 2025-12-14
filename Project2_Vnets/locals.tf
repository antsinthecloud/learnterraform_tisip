locals {

  caf_location_map = {
    "norwayeast"  = "noe"
    "norwaywest"  = "now"
    "northeurope" = "ne"
    "westeurope"  = "we"
    "uksouth"     = "uks"
    "ukwest"      = "ukw"
    "eastus"      = "eus"
    "eastus2"     = "eus2"
    "westus"      = "wus"
    "centralus"   = "cus"
  }

  location_short = lookup(local.caf_location_map, lower(var.location), substr(lower(var.location), 0, 3))

  # ikke i bruk...workload = var.workload    # Web type server osv. Kun VM som har denne akkurat nå. 
  # Sanitize environment name to be usable in resource names (lowercase, replace spaces)
  env      = lower(replace(var.environment, " ", "-")) # BKIT
  instance = var.instance    # 01

  # Base used for VM-specific resources

  # base = "${local.env}-${local.location_short}-${local.instance}"

  # ${local.env} = var.environment


  # Subnet name for alle subnet (join list into a single string)
  subnet_name = "snet-${local.env}-${local.location_short}-${join("-", var.subnets_names)}"

  # VNet name prefix used by the module; final names will be <prefix>-vnet-01, -02, ...
  vnet_name = "vnet-${local.env}-${local.location_short}"

  # Resource groups
  network_rg_name = "rg-net-${local.env}-${local.location_short}-sastest-tf"
 

  tags = {
    project     = var.project
    owner       = var.owner 
    costcenter  = var.costcenter
    deployed_by = "Terraform"
  }
}
