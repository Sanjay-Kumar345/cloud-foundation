output "sanjay" {
  value = module.rg-module.rg-resource
}

output "vnet_names" {
  value = module.vnet-module.vnet-resource
}

output "subnet_ids" {
  value = module.vnet-module.subnet_ids
}

output "vm_names" {
  value = module.vm-module.vm_names
}

output "vm_public_ips" {
  value = module.vm-module.vm_public_ips
}

output "vm_private_ips" {
  value = module.vm-module.vm_private_ips
}
