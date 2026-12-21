data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  for_each                   = var.key_vaults
  name                       = each.value.name
  location                   = each.value.location
  resource_group_name        = each.value.resource_group_name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = each.value.sku_name
  soft_delete_retention_days = 7
  #tfsec:ignore:azure-keyvault-no-purge
  purge_protection_enabled   = each.value.purge_protection_enabled
  rbac_authorization_enabled = false
  tags                       = each.value.tags

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    secret_permissions = [
      "Get",
      "List",
      "Set",
      "Delete",
      "Recover",
      "Backup",
      "Restore",
      "Purge",
    ]
  }

  #tfsec:ignore:azure-keyvault-specify-network-acl
  network_acls {
    default_action = "Allow"
    bypass         = "AzureServices"
  }
}

resource "random_password" "vm_password" {
  for_each         = var.key_vaults
  length           = 16
  special          = true
  override_special = "!@#%^*()-_=+"
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
}

resource "azurerm_key_vault_secret" "vm_username" {
  for_each        = var.key_vaults
  name            = each.value.username_secret_name
  value           = each.value.admin_username
  key_vault_id    = azurerm_key_vault.kv[each.key].id
  content_type    = "text/plain"
  expiration_date = each.value.secret_expiration_date
}

resource "azurerm_key_vault_secret" "vm_password" {
  for_each        = var.key_vaults
  name            = each.value.password_secret_name
  value           = random_password.vm_password[each.key].result
  key_vault_id    = azurerm_key_vault.kv[each.key].id
  content_type    = "password"
  expiration_date = each.value.secret_expiration_date
}
