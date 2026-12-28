resource "azurerm_key_vault" "central" {
  name                = var.key_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id

  sku_name                   = var.key_vault_service_tier
  rbac_authorization_enabled = var.role_based_access_control_enabled
  soft_delete_retention_days = var.soft_delete_retention_days
  purge_protection_enabled   = var.purge_protection_enabled

  public_network_access_enabled = var.public_network_access_enabled

  network_acls {
    default_action             = var.network_access_control_default_action
    bypass                     = var.network_access_control_bypass
    ip_rules                   = var.network_access_control_ipv4_address_rules
    virtual_network_subnet_ids = var.network_access_control_virtual_network_subnet_ids
  }
}
