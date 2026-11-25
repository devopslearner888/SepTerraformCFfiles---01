data "azurerm_client_config" "current" {}

data "azurerm_subscription" "available" {}



data "azurerm_resource_group" "shared" {
    name = var.shared_rg_name
}

data "azurerm_virtual_network" "shared" {
  name = var.shared_vnet_name
  resource_group_name = data.azurerm_resource_group.shared.name
}

data "azurerm_subnet" "web" {
  name = var.shared_subnet_name
  virtual_network_name = data.azurerm_virtual_network.shared.name
  resource_group_name = data.azurerm_resource_group.shared.name
}

data "http" "my_pubic_ip" {
  url = "https://api.ipify.org"
}