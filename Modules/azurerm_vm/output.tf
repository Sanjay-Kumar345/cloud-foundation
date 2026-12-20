output "vm_ids" {
  description = "Map of VM keys to VM resource IDs"
  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.id
  }
}

output "vm_names" {
  description = "Map of VM keys to VM names"
  value = {
    for key, vm in azurerm_linux_virtual_machine.vm :
    key => vm.name
  }
}

output "vm_private_ips" {
  description = "Map of VM keys to private IP addresses"
  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.private_ip_address
  }
}

output "vm_public_ips" {
  description = "Map of VM keys to public IP addresses"
  value = {
    for key, pip in azurerm_public_ip.pip :
    key => pip.ip_address
  }
}
