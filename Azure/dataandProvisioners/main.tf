locals {

    my_ip = chomp(data.http.my_pubic_ip.response_body) # 43.45.23.234this yourip

    common_tags = {
        project = "data and provisioners lab"
        method = "provisioners"
        managed_by = "terraform"
    }

    index_html = templatefile("${path.module}/scripts/index.html.tftpl", {
    vm_name = "vm-${var.prefix}"
    location = data.azurerm_resource_group.shared.location
    vnet_name = data.azurerm_virtual_network.shared.name
    subnet_name = data.azurerm_subnet.web.name
    vnet_space = join(", ", data.azurerm_virtual_network.shared.address_space)
    })

}


resource "azurerm_resource_group" "app" {
  name = "rg-${var.prefix}-app"
  location = data.azurerm_resource_group.shared.location
  tags = local.common_tags
}

resource "azurerm_public_ip" "pip" {
  name = "pip-${var.prefix}"
  location = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  allocation_method = "Static"
}

resource "azurerm_network_security_group" "nsg" {
  name = "nsg-${var.prefix}"
  location = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  tags = local.common_tags
 security_rule {
    name                       = "allow-ssh-from-my-ip"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "${local.my_ip}/32"
    destination_address_prefix = "*"
  }
  security_rule {
    name                       = "allow-HTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}

resource "azurerm_network_interface" "nic" {
  name = "nic-${var.prefix}"
  location = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  tags = local.common_tags

  ip_configuration {
    name = "internal"
    subnet_id = data.azurerm_subnet.web.id # data source
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.pip.id
      }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  network_interface_id = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}


resource "azurerm_linux_virtual_machine" "vm" {
  name = "vm-${var.prefix}"
  location = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  tags = local.common_tags
  size = var.vm_size
  admin_username = var.admin_username
  network_interface_ids = [ azurerm_network_interface.nic.id ]
  disable_password_authentication = true
  admin_ssh_key {
    username = var.admin_username
    public_key = file(pathexpand(var.ssh_public_key_path))
  }
  os_disk {
    caching = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server" # or "server" for Gen2 VMs
    version   = "latest"       # Automatically pulls the latest release
  }
}
