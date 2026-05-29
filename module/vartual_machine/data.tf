data "azurerm_network_interface" "dockernic" {
     name                = "nic-docker"
    resource_group_name = "docker-rg"
    # location            = "WestEurope"
  
}

data "azurerm_key_vault_secret" "vm_pw"{
  name         = "vm-password"
  key_vault_id = var.keyvault_id
}