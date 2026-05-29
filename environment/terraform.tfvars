rgs_pv = {
  rg1 = {
    name     = "docker-rg"
    location = "West Europe"
  }

  rg2 = {
    name     = "new-rg"
    location = "West Europe"
  }

}

vnets_pv = {
  vnet1 = {
    name                = "docker-vnet"
    address_space       = ["10.0.0.0/16"]
    dns_servers         = ["10.0.0.4", "10.0.0.5"]
    resource_group_name = "docker-rg"
    location            = "West Europe"
  }

  #   vnet2 = {
  #     name                = "new-vnet"
  #     address_space       = ["10.0.0.0/16"]
  #     dns_servers         = ["10.0.0.4", "10.0.0.5"]
  #     resource_group_name = "new-rg"
  #     location            = "West Europe"
  #   }
}

pips_pv = {

  pip1 = {
    name                = "pip-docker"
    resource_group_name = "docker-rg"
    location            = "WestEurope"
    allocation_method   = "Static"
  }

  # pip2 = {
  #   name                = "pip-new"
  #   resource_group_name = "new-rg"
  #   location            = "WestEurope"
  #   allocation_method   = "Static"
  # }
}

nics_pv = {
  nic1 = {
    name                = "nic-docker"
    resource_group_name = "docker-rg"
    location            = "WestEurope"
  }

  # nic2 = {
  #   name                = "nic-new"
  #   resource_group_name = "new-rg"
  #   location            = "WestEurope"
  # }

}

subnets_pv = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "docker-rg"
    virtual_network_name = "docker-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }

  # subnet2 = {
  #   name                 = "front-subnet"
  #   resource_group_name  = "new-rg"
  #   virtual_network_name = "new-vnet"
  #   address_prefixes     = ["10.0.2.0/24"]
  # }

  # subnet3 = {
  #   name                 = "back-subnet"
  #   resource_group_name  = "new-rg"
  #   virtual_network_name = "new-vnet"
  #   address_prefixes     = ["10.0.3.0/24"]
  # }

  # subnet4 = {
  #   name                 = "db-subnet"
  #   resource_group_name  = "new-rg"
  #   virtual_network_name = "new-vnet"
  #   address_prefixes     = ["10.0.4.0/24"]
  # }

}

vms_pv = {
  vm1 = {
    name                = "vm-docker"
    resource_group_name = "docker-rg"
    location            = "WestEurope"
    size                = "Standard_D2s_v3"
    admin_username      = "devops@ravi"
    # admin_password      = "ravi@1234"

    disable_password_authentication = false
  }

  # vm2 = {
  #   name                = "frontend-vm"
  #   resource_group_name = "new-rg"
  #   location            = "WestEurope"
  #   size                = "Standard_D2s_v3"
  #   admin_username      = "devops@ravi"
  #   admin_password      = "ravi@1234"

  #   disable_password_authentication = false
  # }

  # vm3 = {
  #   name                = "backend-vm"
  #   resource_group_name = "new-rg"
  #   location            = "WestEurope"
  #   size                = "Standard_D2s_v3"
  #   admin_username      = "devops@ravi"
  #   admin_password      = "ravi@1234"

  #   disable_password_authentication = false
  # }
}

nsgs_pv = {
  nsg1 = {
    name                = "nsg-docker"
    resource_group_name = "docker-rg"
    location            = "WestEurope"
  }

  # nsg2 = {
  #   name                = "nsg-new"
  #   resource_group_name = "new-rg"
  #   location            = "WestEurope"
  # }
}

keyvaults_pv = {
  keyvault1 = {
    name                        = "kv-lokesh5016"
    location                    = "WestEurope"
    resource_group_name         = "docker-rg"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false
    sku_name                    = "standard"
  }

}