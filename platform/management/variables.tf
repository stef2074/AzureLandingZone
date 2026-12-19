variable "target_subscription_id" {
  description = "Azure subscription ID for the target deployment."
  type        = string
  nullable    = false

  validation {
    condition = (
      can(regex("^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}$", var.target_subscription_id)) &&
      var.target_subscription_id != "00000000-0000-0000-0000-000000000000"
    )
    error_message = "target_subscription_id must be a nonzero GUID in 8-4-4-4-12 format."
  }
}

variable "resource_group_name" {
  description = "Name of the Resource Group for the Key Vault."
  type        = string
  nullable    = false

  validation {
    condition = (
      length(var.resource_group_name) >= 1 && length(var.resource_group_name) <= 90 &&
      can(regex("^[\\p{L}\\p{Nd}_.()-]+$", var.resource_group_name)) &&
      !endswith(var.resource_group_name, ".")
    )
    error_message = "resource_group_name must contain 1–90 letters, decimal digits, underscores, periods, parentheses or hyphens and cannot end in a period."
  }
}

variable "location" {
  description = "Azure region where the Key Vault is deployed."
  type        = string
  nullable    = false

  validation {
    condition     = var.location == "eastus2"
    error_message = "location must be eastus2."
  }
}

variable "key_vault_name" {
  description = "Globally unique name of the Key Vault."
  type        = string
  nullable    = false

  validation {
    condition = (
      can(regex("^[A-Za-z][A-Za-z0-9-]{1,22}[A-Za-z0-9]$", var.key_vault_name)) &&
      !strcontains(var.key_vault_name, "--")
    )
    error_message = "key_vault_name must start with a letter, end with a letter or digit and contain 3–24 ASCII letters, digits or hyphens without consecutive hyphens."
  }
}

variable "sku_name" {
  description = "Service tier of the Key Vault."
  type        = string
  nullable    = false

  validation {
    condition     = var.sku_name == "standard"
    error_message = "sku_name must be standard."
  }
}

variable "rbac_authorization_enabled" {
  description = "Whether Azure RBAC authorizes Key Vault data access."
  type        = bool
  nullable    = false

  validation {
    condition     = var.rbac_authorization_enabled
    error_message = "rbac_authorization_enabled must be true."
  }
}

variable "soft_delete_retention_days" {
  description = "Days that deleted vaults and objects remain recoverable."
  type        = number
  nullable    = false

  validation {
    condition = (
      floor(var.soft_delete_retention_days) == var.soft_delete_retention_days &&
      contains([7, 90], var.soft_delete_retention_days)
    )
    error_message = "soft_delete_retention_days must be either 7 or 90 days."
  }
}

variable "purge_protection_enabled" {
  description = "Whether early permanent deletion is blocked."
  type        = bool
  nullable    = false
}

variable "public_network_access_enabled" {
  description = "Whether the public Key Vault endpoint is enabled."
  type        = bool
  nullable    = false

  validation {
    condition     = var.public_network_access_enabled
    error_message = "public_network_access_enabled must be true."
  }
}

variable "network_acls_default_action" {
  description = "Action for unmatched Key Vault network requests."
  type        = string
  nullable    = false

  validation {
    condition     = var.network_acls_default_action == "Deny"
    error_message = "network_acls_default_action must be Deny."
  }
}

variable "network_acls_bypass" {
  description = "Services exempt from Key Vault network rules."
  type        = string
  nullable    = false

  validation {
    condition     = var.network_acls_bypass == "None"
    error_message = "network_acls_bypass must be None."
  }
}

variable "network_acls_ip_rules" {
  description = "Approved public IPv4 addresses for Key Vault access."
  type        = list(string)
  nullable    = false

  validation {
    condition = (
      length(var.network_acls_ip_rules) > 0 &&
      length(distinct(var.network_acls_ip_rules)) == length(var.network_acls_ip_rules) &&
      alltrue([
        for rule in var.network_acls_ip_rules : try(
          # Round-trip each host to reject noncanonical addresses and prefixes.
          cidrnetmask(rule) == "255.255.255.255" &&
          rule == "${cidrhost(rule, 0)}/32" &&
          # Exclude private, shared, special-use, multicast and reserved space.
          !can(regex("^(0|10|127|22[4-9]|2[3-4][0-9]|25[0-5])[.]", rule)) &&
          !can(regex("^(100[.](6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])|169[.]254|172[.](1[6-9]|2[0-9]|3[01])|192[.]168|198[.]1[89])[.]", rule)) &&
          !can(regex("^(192[.]0[.](0|2)|192[.]88[.]99|198[.]51[.]100|203[.]0[.]113)[.]", rule)),
          false
        )
      ])
    )
    error_message = "network_acls_ip_rules must contain one or more unique public IPv4 addresses in canonical /32 notation."
  }
}

variable "network_acls_virtual_network_subnet_ids" {
  description = "Subnet IDs allowed through the Key Vault firewall."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.network_acls_virtual_network_subnet_ids) == 0
    error_message = "network_acls_virtual_network_subnet_ids must be empty."
  }
}

variable "owner_principal_id" {
  description = "Microsoft Entra object ID of the project owner."
  type        = string
  nullable    = false

  validation {
    condition = (
      can(regex("^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}$", var.owner_principal_id)) &&
      var.owner_principal_id != "00000000-0000-0000-0000-000000000000"
    )
    error_message = "owner_principal_id must be a nonzero GUID in 8-4-4-4-12 format."
  }
}

variable "owner_role_definition_name" {
  description = "Built-in Key Vault role assigned to the project owner."
  type        = string
  nullable    = false

  validation {
    condition     = var.owner_role_definition_name == "Key Vault Secrets Officer"
    error_message = "owner_role_definition_name must be Key Vault Secrets Officer."
  }
}
