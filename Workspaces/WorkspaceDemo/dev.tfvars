project               = "amexgold"
location              = "canadacentral"
vnet_address_space    = "10.10.0.0/16"
subnet_address_prefix = "10.10.1.0/24"
vm_count              = 1
vm_size               = "Standard_B1s"
admin_username        = "azureuser"

storage_account_count  = 1
storage_account_prefix = "amexgoldsa"

dev--> rg-myapp-dev
prod---> rg-myapp-prod

variable "environment"

type = string


environment = "dev"
environment ="prod"

locals {
    resourcegroupname = rg-myapp-${var.environment}
}