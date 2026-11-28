terraform {
  required_version = ">=1.12"
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = ">5.0"
    }
    http = {
        source = "hashicorp/http"
        version = ">=3.5"
    }

  }
}

provider "azurerm" {
  features {}
}


# ssh-keygen -t rsa -b 4096 -f $HOME\.shh\azure_vm_key