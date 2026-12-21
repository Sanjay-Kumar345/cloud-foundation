output "key_vault_ids" {
  description = "Map of Key Vault keys to resource IDs"
  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.id
  }
}

output "key_vault_names" {
  description = "Map of Key Vault keys to names"
  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.name
  }
}

output "key_vault_uris" {
  description = "Map of Key Vault keys to vault URIs"
  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.vault_uri
  }
}

output "vm_admin_usernames" {
  description = "Map of Key Vault keys to stored VM admin usernames"
  value = {
    for key, secret in azurerm_key_vault_secret.vm_username :
    key => secret.value
  }
  sensitive = true
}

output "vm_admin_passwords" {
  description = "Map of Key Vault keys to stored VM admin passwords"
  value = {
    for key, secret in azurerm_key_vault_secret.vm_password :
    key => secret.value
  }
  sensitive = true
}
