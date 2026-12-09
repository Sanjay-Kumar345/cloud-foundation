resource "azurerm_resource_group" "cloudrgs" {
    for_each = var.rg-name
    name     = each.value.name
    location = each.value.location
    tags = {
        environment = each.value.tags.environment

    }
  
}
