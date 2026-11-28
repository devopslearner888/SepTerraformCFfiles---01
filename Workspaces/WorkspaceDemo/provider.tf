terraform {
  required_version = ">=1.12"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">5.0"
    }
  }
}

provider "azurerm" {
  features {}
  # subscription_id = "eb2e4db4-1889-4351-9b48-102efd8a3a57"
}

# provider "azurerm" {
#   alias = "prod"
#   features {}
#   subscription_id = "8f35e26c-9721-470d-ba9c-5e09a550ecb3"
# }


# resource "azurerm_resource_group" "dev_rg" {
#   name = "devrg"
#   location = "canadacentral"
# }

# resource "azurerm_resource_group" "prod_rg" {
#   provider = azurerm.prod
#   name = "prodrg"
#   location = "canadacentral"
# }