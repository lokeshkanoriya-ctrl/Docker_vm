# module "rgs" {
#   source = "../module/resource_group"
#   rgs    = var.rgs_pv

# }

# module "vnets" {
#   depends_on = [module.rgs]
#   source     = "../module/vnet"
#   vnets      = var.vnets_pv
# }

# module "subnets" {
#   depends_on = [module.rgs, module.vnets]
#   source     = "../module/subnet"
#   subnets    = var.subnets_pv
# }

# module "pips" {
#   depends_on = [module.rgs]
#   source     = "../module/public_ip"
#   pips       = var.pips_pv
# }

# module "nics" {
#   depends_on = [module.rgs, module.vnets, module.subnets]
#   source     = "../module/network_interface"
#   nics       = var.nics_pv
# }


# module "vms" {
#   depends_on = [module.rgs, module.nics, module.keyvaults]
#   source     = "../module/vartual_machine"
#   keyvault_id = module.keyvaults.keyvault_id
#   vms        = var.vms_pv
# }

# module "nsgs" {
#   depends_on = [module.rgs]
#   source     = "../module/NSG"
#   nsgs       = var.nsgs_pv
# }

# module "nic_nsg_association" {
#   depends_on = [module.nics, module.nsgs]
#   source     = "../module/nic_nsg_association"
#   nic_id     = module.nics.nic_id
#   nsg_id     = module.nsgs.nsg_id
# }

# module "keyvaults" {
#   depends_on = [module.rgs]
#   source     = "../module/key_vault"
#   keyvaults  = var.keyvaults_pv
# }