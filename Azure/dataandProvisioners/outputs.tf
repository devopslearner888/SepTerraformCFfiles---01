output "logged_in_subscription" {
    value = data.azurerm_client_config.current.subscription_id
}

output "Existing_Subnet_id" {
  value = data.azurerm_subnet.web.id
}

output "my_public_ip" {
  value = local.my_ip
}

output "vm_public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "website_url" {
  value = "http://${azurerm_public_ip.pip.ip_address}"
}

output "SSH_Command" {
  value = "ssh -i ${var.ssh_private_key_path} ${var.admin_username}@${azurerm_public_ip.pip.ip_address}"
}