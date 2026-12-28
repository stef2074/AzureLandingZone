# Azure Key Vault

This module creates one Azure Key Vault with inline firewall rules. It inherits the caller's default AzureRM provider. The caller owns state, the Resource Group, role assignments and provider recovery and purge settings. Keep secret values outside Terraform.

## Resources

The child manages only `azurerm_key_vault.central`.

## Prerequisites

See the [Management root](../../platform/management/main.tf) for the complete call. Pass the managed Resource Group's name and location and the provider's tenant ID. Supply all [required inputs](variables.tf) explicitly. The module returns the vault's ARM ID (`id`), name (`name`) and service endpoint (`vault_uri`).

Use Terraform >= 1.8.0 and AzureRM ~> 4.0. Verify support for `rbac_authorization_enabled` against the caller's lock. Management selects AzureRM 4.81.0.

## Deployment

Review the plan from the deployment root on the host. For ALZ-18, verify East US 2, Standard tier, Azure RBAC and public access restricted to approved public IPv4 /32 rules. Require default action Deny, bypass None and no subnet rules. The module does not validate these settings.

Management deployed `kv-alz-security` in the existing `rg-security`. Require 90 days of soft-delete retention and enabled purge protection. Retention is fixed at creation and enabled purge protection cannot be disabled. Soft deletion reserves the vault name. Keep automatic recovery and purge disabled.

## Terraform State

The child has no separate backend. The [Management root](../../platform/management/README.md#terraform-state) tracks `module.key_vault.azurerm_key_vault.central` alongside the group and assignment in independent Management state.
