module "rg-module" {
  source  = "../../Modules/azurerm_resource_group"
  rg-name = var.rg-name
}

module "vnet-module" {
  source = "../../Modules/azurerm_vnet"

  vnet-name = {
    for key, vnet in var.vnet-config :
    key => {
      name                = vnet.name
      location            = vnet.location
      resource_group_name = module.rg-module.rg-resource[vnet.rg_key]
      address_space       = vnet.address_space
      tags                = vnet.tags
    }
  }

  subnets = {
    for key, subnet in var.subnet-config :
    key => {
      name                = subnet.name
      resource_group_name = module.rg-module.rg-resource[subnet.rg_key]
      vnet_key            = subnet.vnet_key
      address_prefixes    = subnet.address_prefixes
    }
  }
}

module "kv-module" {
  source = "../../Modules/azurerm_key_vault"

  key_vaults = {
    for key, kv in var.kv-config :
    key => {
      name                     = kv.name
      location                 = kv.location
      resource_group_name      = module.rg-module.rg-resource[kv.rg_key]
      purge_protection_enabled = kv.purge_protection_enabled
      admin_username           = kv.admin_username
      tags                     = kv.tags
    }
  }
}

module "vm-module" {
  source = "../../Modules/azurerm_vm"

  vms = {
    for key, vm in var.vm-config :
    key => {
      name                = vm.name
      location            = vm.location
      resource_group_name = module.rg-module.rg-resource[vm.rg_key]
      subnet_id           = module.vnet-module.subnet_ids[vm.subnet_key]
      size                = vm.size
      admin_username      = module.kv-module.vm_admin_usernames[vm.kv_key]
      admin_password      = module.kv-module.vm_admin_passwords[vm.kv_key]
      tags                = vm.tags
    }
  }
}

