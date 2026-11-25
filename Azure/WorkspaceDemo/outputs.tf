output "workspace" {
  value = terraform.workspace
}

output "resource_group_name" {
    value = module.resource_group.name
}

output "virtual_machine_name" {
  value = module.virtualmachine.vm_name
}

output "virtual_network_name" {
  value = module.network.vnet_name
}

# output "vm_pip" {
#   value = module.virtualmachine.private_ip_address
# }