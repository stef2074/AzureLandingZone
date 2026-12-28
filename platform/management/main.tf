resource "azurerm_resource_group" "security" {
  name     = var.resource_group_name
  location = var.location
}

data "azurerm_client_config" "current" {}

module "key_vault" {
  source = "../../modules/key-vault"

  resource_group_name = azurerm_resource_group.security.name
  location            = azurerm_resource_group.security.location
  tenant_id           = data.azurerm_client_config.current.tenant_id

  key_vault_name                    = var.key_vault_name
  key_vault_service_tier            = var.key_vault_service_tier
  role_based_access_control_enabled = var.role_based_access_control_enabled
  soft_delete_retention_days        = var.soft_delete_retention_days
  purge_protection_enabled          = var.purge_protection_enabled

  public_network_access_enabled                     = var.public_network_access_enabled
  network_access_control_default_action             = var.network_access_control_default_action
  network_access_control_bypass                     = var.network_access_control_bypass
  network_access_control_ipv4_address_rules         = var.network_access_control_ipv4_address_rules
  network_access_control_virtual_network_subnet_ids = var.network_access_control_virtual_network_subnet_ids
}

resource "azurerm_role_assignment" "owner_secrets_officer" {
  scope                = module.key_vault.id
  role_definition_name = var.owner_role_definition_name
  principal_id         = var.owner_principal_id
}
