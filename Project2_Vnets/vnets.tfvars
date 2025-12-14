// Root variables and example VNETs/subnets. Edit values as needed.

subscription_id = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70"
location        = "NorwayEast"
instance        = "01"
environment     = "Kunde 1"
owner           = "IT driftselskap AS"
costcenter      = "1234"
project         = "Vnet i Azure med gjenbrukbar code ved bruk av module"

// Define as many VNets as you need below. Each VNet can contain many subnets.
vnets = [
  {
    name          = "local.vnet_name"
    address_space = "10.10.0.0/16"
    subnets = [
      { name = "app", address_prefix = "10.10.1.0/24" },
      { name = "db",  address_prefix = "10.10.2.0/24" }
    ]
  },
  {
    name          = "local.vnet_name"
    address_space = "10.20.0.0/16"
    subnets = [
      { name = "app", address_prefix = "10.20.1.0/24" },
      { name = "db",  address_prefix = "10.20.2.0/24" },
      { name = "infra", address_prefix = "10.20.3.0/24" }
    ]
  },
  {
    name          = "local.vnet_name"
    address_space = "10.30.0.0/16"
    subnets = [
      { name = "default", address_prefix = "10.30.1.0/24" }
    ]
  }
]
