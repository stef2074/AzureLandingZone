variable "resource_group_name" {
  description = "Name of the Resource Group containing the Key Vault."
  type        = string
}

variable "location" {
  description = "Azure region where the Key Vault is deployed."
  type        = string
}

variable "key_vault_name" {
  description = "Name of the Key Vault."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID for Key Vault authorization."
  type        = string
}

variable "key_vault_service_tier" {
  description = "Service tier of the Key Vault."
  type        = string
}

variable "role_based_access_control_enabled" {
  description = "Whether Azure RBAC authorizes Key Vault data access."
  type        = bool
}

variable "soft_delete_retention_days" {
  description = "Number of days deleted Key Vaults and their objects remain recoverable."
  type        = number
}

variable "purge_protection_enabled" {
  description = "Whether early permanent deletion is blocked."
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Whether the public Key Vault endpoint is enabled."
  type        = bool
}

variable "network_access_control_default_action" {
  description = "Action for unmatched Key Vault network requests."
  type        = string
}

variable "network_access_control_bypass" {
  description = "Services exempt from Key Vault network rules."
  type        = string
}

variable "network_access_control_ipv4_address_rules" {
  description = "Approved public IPv4 addresses for Key Vault access."
  type        = list(string)
}

variable "network_access_control_virtual_network_subnet_ids" {
  description = "Subnet IDs allowed through the Key Vault firewall."
  type        = list(string)
}
