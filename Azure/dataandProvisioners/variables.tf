variable "subscription_id" {
  type = string
  default = "eb2e4db4-1889-4351-9b48-102efd8a3a57"
}

variable "shared_rg_name" {
  type = string
  default = "rg-shared-network"
}

variable "shared_vnet_name" {
  type = string
  default = "vnet-shared"
}

variable "shared_subnet_name" {
  type = string
  default = "snet-web"
}

# values for new resource

variable "prefix" {
  type = string
  default = "webprov"
}

variable "vm_size" {
  type = string
  default = "Standard_B1s"
}

variable "admin_username" {
  type = string
  default = "devopsuser"
}

variable "ssh_public_key_path" {
  type = string
  default = "~/.ssh/azure_vm_key.pub"
}


variable "ssh_private_key_path" {
  type = string
  default = "~/.ssh/azure_vm_key"
}