provider "azurerm" {
  features {
    # Recovery and permanent deletion require separate authorization.
    key_vault {
      recover_soft_deleted_key_vaults = false
      purge_soft_delete_on_destroy    = false
    }
  }

  subscription_id                 = var.target_subscription_id
  resource_provider_registrations = "none"
}
