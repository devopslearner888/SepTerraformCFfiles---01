resource "azurerm_resource_group" "rg" {
  name = "rg-import-demo"
  location = "canadacentral"
  tags = {
    env = "demo"
  }
}

resource "azurerm_storage_account" "sa" {
  name                     = "amexsa231120236"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  min_tls_version          = "TLS1_2"
  public_network_access =  "Enabled"
}

resource "azurerm_virtual_network" "vnet" {
    name = "vnet-import-demo"
    location = azurerm_resource_group.rg.location
    address_space = ["10.0.0.0/16"]
    resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "snet" {
    name = "snet-demo"
    resource_group_name = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = ["10.0.1.0/24"]
    default_outbound_access_enabled = false
}

resource "azurerm_subnet" "snet2" {
    name = "snet-demo1"
    resource_group_name = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = ["10.0.2.0/24"]
    default_outbound_access_enabled = false
}