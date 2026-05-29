data "azurerm_subnet" "subnet" {
 name                 = "frontend-subnet"
  virtual_network_name = "docker-vnet"
  resource_group_name  = "docker-rg"
}

data "azurerm_public_ip" "pip" {
  name = "pip-docker" 
  resource_group_name = "docker-rg"
}

# data "azurerm_subnet" "subnetnew" {
#  name                 = "front-subnet"
#   virtual_network_name = "new-vnet"
#   resource_group_name  = "new-rg"
# }

# data "azurerm_public_ip" "pipnew" {
#   name = "pip-new" 
#   resource_group_name = "new-rg"
# }

