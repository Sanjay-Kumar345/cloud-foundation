variable "rg-name" {
  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
}

variable "vnet-config" {
  description = "Map of virtual networks for PROD"
  type = map(object({
    name          = string
    location      = string
    rg_key        = string
    address_space = list(string)
    tags          = optional(map(string), {})
  }))
}

variable "subnet-config" {
  description = "Map of subnets for PROD"
  type = map(object({
    name             = string
    rg_key           = string
    vnet_key         = string
    address_prefixes = list(string)
  }))
}

variable "kv-config" {
  description = "Map of Azure Key Vaults for PROD"
  type = map(object({
    name                     = string
    location                 = string
    rg_key                   = string
    purge_protection_enabled = optional(bool, false)
    admin_username           = optional(string, "azureuser")
    tags                     = optional(map(string), {})
  }))
}

variable "vm-config" {
  description = "Map of Linux VMs for PROD"
  type = map(object({
    name       = string
    location   = string
    rg_key     = string
    subnet_key = string
    kv_key     = string
    size       = optional(string, "Standard_D2alds_v6")
    tags       = optional(map(string), {})
  }))
}
