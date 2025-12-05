# Lim inn verdiene fra 'terraform output backend_hcl_template' etter bootstrap.
# Eksempel:
# resource_group_name  = "rg-tfstate-<suffix>"
# storage_account_name = "sttf<suffix>"
# container_name       = "tfstate"
# use_azuread_auth     = true
# use_cli              = true


#storage_account_primary_access_key = <sensitive>
#key_vault_name = "sas-tfbackend-44345"
#--container_name = "sastfstate"
#--resource_group_name = "rg-terraform-backend-sas"
#--storage_account_name = "sasstatebackend442155445"
#--use_azuread_auth     = true
#--use_cli              = true


#key_vault_name = "sas-tfbackend-1980-6"
#key_vault_uri = "https://sas-tfbackend-1980-6.vault.azure.net/"
#storage_account_primary_access_key = <sensitive>

container_name = "sastfstate1980"
resource_group_name = "rg-terraform-backend-sas-b"
storage_account_name = "sasstatebackend19831611b"
use_azuread_auth     = true
use_cli              = true


