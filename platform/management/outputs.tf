output "key_vault_id" {
  description = "Azure resource ID of the Key Vault."
  value       = module.key_vault.id
}

output "key_vault_name" {
  description = "Name of the Key Vault."
  value       = module.key_vault.name
}

output "key_vault_uri" {
  description = "Service URI of the Key Vault."
  value       = module.key_vault.vault_uri
}
