resource "terraform_data" "configure_vm" {
  triggers_replace = [
    azurerm_linux_virtual_machine.vm.id,
    filesha256("${path.module}/scripts/install_nginx.sh"),
    sha256(local.index_html)
  ]

  depends_on = [ azurerm_network_interface_security_group_association.nic_nsg ]

  input = {
    vm_name = azurerm_linux_virtual_machine.vm.name
    host = azurerm_public_ip.pip.ip_address
    user = var.admin_username
    key_path = var.ssh_private_key_path
    details_file = "${path.module}/vm-details.txt"

  }

  connection {
    type = "ssh"
    host = self.input.host
    user = self.input.user
    private_key = file(pathexpand(self.input.key_path))
    timeout = "5m"
  }
  provisioner "file" {
    content = local.index_html
    destination = "/tmp/index.html"
  }

  provisioner "remote-exec" {
    script = "${path.module}/scripts/install_nginx.sh"
  }

  provisioner "local-exec" {
    interpreter = [ "PowerShell" , "-Command"]
    command = "Set-Content -Path '${self.input.details_file}' -Value 'Website:http://${self.input.host}'"
  }
 
    


}