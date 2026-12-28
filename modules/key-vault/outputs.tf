output "id" {
  description = "Azure resource ID of the Key Vault."
  value       = azurerm_key_vault.central.id
}

output "name" {
  description = "Name of the Key Vault."
  value       = azurerm_key_vault.central.name
}

output "vault_uri" {
  description = "Service URI of the Key Vault."
  value       = azurerm_key_vault.central.vault_uri
}
