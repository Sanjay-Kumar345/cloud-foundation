output "rg-resource" {
  value = {
    for key, rg in azurerm_resource_group.cloudrgs :
    key => rg.name
  }
}