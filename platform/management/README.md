# Platform Management

This root targets Development for temporary validation and Management for the permanent centralized Azure Key Vault. Both deployments use the same configuration with separate state.

## Resources

The foundation declares inputs and configures AzureRM. It currently defines no resources or outputs. Keep secret values outside Terraform.

### Planned Security Resources

- Dedicated Resource Group
- Centralized Azure Key Vault deployed through a reusable module
- Key Vault Secrets Officer role assignment scoped to the vault for the project owner

## Local authentication scope

The [KeePassXC tutorial](../../docs/tutorials/terraform-keepassxc-authentication.md) records the owner's non-deploying plan for temporary Development with the Management backend, container `tfstate` and key `platform-management-development.tfstate`. This checkout lacks the exact tested resource configuration. The local exception covers neither permanent Management nor role assignments, apply or state migration. It leaves the following prerequisites and ALZ-18 approval gates in place.

## Prerequisites

Complete these checks before running Terraform in each phase.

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
- Confirm ownership of the dedicated Resource Group.
- Check global vault name availability.
- Review the deleted vault inventory.
- Check current Standard operation and storage costs against the approved budget.

### Prepare local configuration

The templates form the Temporary Development pair. Obtain separate authorization before creating local files.

- Copy the [variable template](terraform.tfvars.example) to `terraform.tfvars` only if the destination is absent.
- Copy the [backend template](backend.tf.example) to `backend.tf` only if the destination is absent.
- Replace placeholders privately. Supply all required inputs and keep credentials out of both files.

## Deployment

Follow the [approved plan](../../docs/reports/ALZ-18/implementation-plan.md) for separate validation, deployment, permission and cleanup approvals. Repeat the applicable steps for each phase.

### 1. Verify the phase

Check both local files against the complete phase configuration before initialization, planning and application. Individual variable checks cannot verify the phase.

| Setting | Temporary Development | Permanent Management |
|---|---|---|
| `target_subscription_id` | Development subscription ID | Management subscription ID |
| Management backend key | `platform-management-development.tfstate` | `platform-management.tfstate` |
| `resource_group_name` | `rg-security-test` | `rg-security` |
| `key_vault_name` | `kv-alz-test` | `kv-alz-management` |
| `soft_delete_retention_days` | 7 | 90 |
| `purge_protection_enabled` | false | true |

Both phases use `eastus2`, Standard SKU, Azure RBAC and the owner role above. Enable public access with default action `Deny`, bypass `None` and no subnet rules. Supply only verified, unique public IPv4 /32 addresses.

### 2. Initialize and validate

Complete the Terraform State checks below before authorized initialization. Review the selected provider version, schema and lock file afterward. Obtain authorization for validation and planning. The owner runs negative plans on the host against Development only. Never save or apply them.

### 3. Review and deploy

Obtain owner approval of the phase plan, costs and protection settings. Retention is fixed at creation and enabled purge protection cannot be disabled. Obtain separate authorization before applying or granting or removing permissions.

### 4. Verify access and remove test secrets

Obtain separate approval for each dummy secret write, deletion and host operation. During dummy secret testing, the only permitted workstation operation is the separately authorized GET. For access failures, check actual client egress, DNS, HTTPS and RBAC propagation before retrying. Keep the firewall restrictions intact. Verify deletion of each test secret and allow the protected Management record to expire after 90 days.

### 5. Clean up Temporary Development

Never run temporary cleanup against Management. Obtain owner acceptance of Development validation and separate destruction authorization. AzureRM automatic vault recovery and purge on destroy are disabled. After destruction, verify the deleted vault and scheduled seven-day expiry. Its name remains reserved. Recovery or early Development purge requires separate approval.

## Terraform State

| Deployment | Backend key |
|---|---|
| Temporary Development | `platform-management-development.tfstate` |
| Permanent Management | `platform-management.tfstate` |

Use the default workspace and bootstrap-managed Management storage for both phases. Verify the subscription, storage account, container, key, blob history, leases and ownership before use. Stop on unexpected state or uncertain ownership. Keep locking enabled.

After Development cleanup acceptance, switch both local files together. Obtain fresh authorization for `terraform init -reconfigure` without state migration. Verify cached backend settings before state access, discard stale plans and preserve both state histories.
