variable "key_vaults" {
  description = "Map of Azure Key Vaults and their VM credential secrets"
  type = map(object({
    name                     = string
    location                 = string
    resource_group_name      = string
    sku_name                 = optional(string, "standard")
    purge_protection_enabled = optional(bool, false)
    admin_username           = optional(string, "azureuser")
    username_secret_name     = optional(string, "vm-admin-username")
    password_secret_name     = optional(string, "vm-admin-password")
    secret_expiration_date   = optional(string, "2027-12-31T23:59:59Z")
    tags                     = optional(map(string), {})
  }))
}
