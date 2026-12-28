# Platform Management

On 28 December 2026 the owner verified deployment to Management using independent state. The initial attempt created only `rg-security`. The revised deployment preserved it and added `kv-alz-security` and the owner’s vault-scoped Key Vault Secrets Officer assignment. The original `kv-security` conflict remains unexplained. See the [deployment record](../../docs/reports/ALZ-18/key-vault-implementation.md).

The owner verified Management authentication and RBAC changes for `sp-terraform`. The [earlier workstation procedure](../../docs/tutorials/terraform-keepassxc-authentication.md) documents the historical Development target.

## Resources

The root defines `azurerm_resource_group.security`, reads the provider tenant and calls the [Key Vault module](../../modules/key-vault/README.md). It exports `key_vault_id`, `key_vault_name` and `key_vault_uri`. The root defines the owner's vault-scoped Key Vault Secrets Officer assignment as `azurerm_role_assignment.owner_secrets_officer`.

## Prerequisites

Complete these checks before running Terraform for Management.

- Obtain project owner approval for the planned operations.
- The owner performs all Terraform checks and commands on the host, including provider authentication and backend checks.
- Confirm Terraform >= 1.8.0 and the AzureRM constraint ~> 4.0.
- Verify external authentication.
- Confirm the effective tenant and target subscription.
- Verify the owner's Microsoft Entra object ID.
- Check deployment permissions.
- Check role assignment permissions.
- Verify independent access to the Management backend.
- Confirm required namespaces are registered. AzureRM automatic provider registration is disabled.
- Check applicable policies.
- Confirm Management state tracks `rg-security` at `azurerm_resource_group.security`. Stop on ownership conflicts.
- Review the deleted vault inventory.
- The owner reviewed and accepted Standard operation and storage costs. No separate budget was required.

### Prepare local configuration

The templates form the Management pair. Obtain authorization before preparing or updating either private file. Reconcile existing files together without overwriting local settings.

- Copy the [variable template](terraform.tfvars.example) to `terraform.tfvars` only if the destination is absent.
- Copy the [backend template](backend.tf.example) to `backend.tf` only if the destination is absent.
- Replace placeholders privately. Supply all required inputs and keep credentials out of both files.

## Deployment

Follow the [current implementation plan](../../docs/reports/ALZ-18/implementation-plan.md). Before initialization, planning and application, verify both subscriptions are Management and check the state settings below. Review the actual inputs and plan against these values.

- Existing `rg-security` and deployed Standard `kv-alz-security` in `eastus2`, Azure RBAC enabled.
- Public access enabled, default `Deny`, bypass `None`, unique verified approved public IPv4 /32 rules only and no subnet rules.
- Soft delete enabled for 90 days and purge protection enabled. Retention is fixed at creation and enabled purge protection cannot be disabled. Keep automatic recovery and purge disabled.

The final name availability check passed before creation. The approved creation plan added only the vault and owner assignment. The post-deployment plan reported no changes. For future authorized changes, review a fresh plan and stop on unexpected actions. Permission changes and deployment require separate authorization.

The owner verified the settings above and effective access from the approved network. Rejection from an unapproved source was not independently tested. The authorized dummy secret test passed through version-specific retrieval, comparison and deletion. No active secrets remained. One soft-deleted test record remained under retention. The owner confirmed no changes in the post-deletion plan. See the [deployment tutorial](../../docs/tutorials/management-key-vault-deployment.md) for the procedure and evidence limits.

## Terraform State

Use the default workspace and bootstrap-managed Management storage, container `tfstate`, key `platform-management.tfstate`. Verify ownership, history, leases and exclusive access before use. Keep locking enabled. Stop on unexpected state. Use a clean initialization or separately authorized backend reconfiguration without migration. Check cached settings before state access. Preserve historical state and invalidate stale plans.
