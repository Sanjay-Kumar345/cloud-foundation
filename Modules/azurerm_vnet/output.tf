output "vnet-resource" {
  description = "Map of VNet keys to VNet names"
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.name
  }
}

output "vnet_ids" {
  description = "Map of VNet keys to VNet IDs"
  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.id
  }
}

output "subnet_ids" {
  description = "Map of subnet keys to subnet IDs"
  value = {
    for key, subnet in azurerm_subnet.subnets :
    key => subnet.id
  }
}
