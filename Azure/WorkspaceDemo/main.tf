module "resource_group" {
  source   = "./modules/resource-group"
  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.tag
}

module "network" {
  source                = "./modules/network"
  name_prefix           = local.name_prefix
  location              = module.resource_group.location
  resource_group        = module.resource_group.name
  vnet_address_space    = var.vnet_address_space
  subnet_address_prefix = var.subnet_address_prefix
  tags                  = local.tag
}

module "virtualmachine" {
  source         = "./modules/vm"
  name_prefix    = local.name_prefix
  resource_group = module.resource_group.name
  location       = module.resource_group.location
  subnet_id      = module.network.subnet_id
  vm_count       = var.vm_count
  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password
  tags           = local.tag

}

module "storage" {
  source                 = "./modules/storage"
  env                    = local.env
  resource_group_name    = module.resource_group.name
  location               = module.resource_group.location
  storage_account_count  = var.storage_account_count
  storage_account_prefix = var.storage_account_prefix
  tags                   = local.tag
}