output "rg-resource" {
    value = {
        for rg, key in azurerm_resource_group.cloudrgs :
        key => rg.name
          
    }
  
}