# Deploy Azure Key Vault to Management

ALZ-18 centralized secret storage in Management while keeping secret values outside Terraform. This walkthrough follows the [owner-verified deployment](../reports/ALZ-18/key-vault-implementation.md#final-reconciliation--28-december-2026) on 28 December 2026. The vault is already deployed. The creation steps explain the original rollout and do not authorize a replay.

## Understand the deployment boundary

The [Management root](../../platform/management/main.tf) passes the managed Resource Group's name and location and the current provider tenant to the [vault module](../../modules/key-vault/README.md). The child inherits AzureRM and returns the vault ID, name and URI. The root uses the ID to scope the owner's Key Vault Secrets Officer assignment to this vault. Neither the Terraform identity nor the sandbox needs a new secret grant.

## Prepare the owner workstation

1. Follow the [current plan](../reports/ALZ-18/implementation-plan.md) and [Management prerequisites](../../platform/management/README.md#prerequisites). Use Terraform >= 1.8.0 on the host and check the root lock against AzureRM ~> 4.0 (4.81.0 for this deployment). The owner verified Management authentication and RBAC for `sp-terraform`. The [KeePassXC example](terraform-keepassxc-authentication.md) used Development permissions.
2. Verify tenant, subscription, provider registrations, policies, deployment and grant permissions, and the owner's Entra object ID. Check backend blob and lease access independently. Review Standard operation and storage costs. The owner accepted costs without a separate budget. No monetary estimate or actual charge is recorded here.
3. With approval, reconcile the private files in `platform/management` against the [backend](../../platform/management/backend.tf.example) and [input](../../platform/management/terraform.tfvars.example) examples. Keep credentials out of both. Verify Management for both targets, the default workspace and exclusive use of `tfstate/platform-management.tfstate`. Check history, leases, overrides and cached settings. Keep locking enabled. Initialize cleanly or obtain separate approval to reconfigure without migration.

## Review the vault settings

The following excerpt shows the protection settings supplied by the caller. The module accepts explicit inputs without enforcing the ALZ-18 values.

```hcl
role_based_access_control_enabled     = true
soft_delete_retention_days            = 90
purge_protection_enabled              = true
public_network_access_enabled         = true
network_access_control_default_action = "Deny"
network_access_control_bypass         = "None"
```

Use Standard in `eastus2`. Allow only verified public IPv4 /32 addresses and no subnets. A public endpoint still requires an allowed network path and data-plane authorization. Confirm retention before creation because it is fixed. Purge protection cannot be disabled once enabled. Keep automatic provider registration, vault recovery and purge disabled.

## Handle partial deployment and review the plan

The first apply created `rg-security`. Azure then returned HTTP 409 `VaultAlreadyExists` for `kv-security` despite a successful availability check. The cause remains unknown. Preserve state on failure, check ownership and deleted vaults, and stop for owner direction. Never purge to resolve an unknown conflict.

The owner approved `kv-alz-security`. Management state already tracked `azurerm_resource_group.security`, so the revised plan had to preserve it. Discard stale plans after changing inputs. These illustrative owner-host checks start at the repository root after authorized initialization and backend verification.

```bash
cd platform/management
terraform fmt -check ../../modules/key-vault
terraform fmt -check
terraform validate
terraform plan
```

Formatting and validation passed. The owner approved exactly two additions, the vault and the owner assignment, with zero changes or deletions. Stop on any unexpected action. Verify name availability again and obtain separate grant and deployment authorizations before applying the reviewed plan.

## Verify deployment and access

The final availability check passed. Terraform preserved the group, created the vault and assignment, and released the lock. Compare deployed settings and root outputs with the intended vault and check for drift. The owner verified the settings and assignment. The post-deployment plan showed **no changes**.

Allow for RBAC propagation. If access fails, check the caller, vault scope, DNS, HTTPS and actual outbound IPv4 address against the firewall. Approved-network access succeeded. Rejection from an unapproved source was not independently tested.

## Verify secret handling and cleanup

With separate authorization for each operation, use a non-sensitive dummy secret outside Terraform. Write it, retrieve the exact version on the host, compare without printing the value, then delete it and inspect both active and deleted inventories.

All four operations passed. The test command exposed the dummy value, though retrieval output did not. Zero active secrets and one soft-deleted dummy remained. Scheduled purge was 28 March 2027 at 17:33:48 UTC. The owner confirmed **no changes** in the plan after deletion. A clean plan checks drift. It cannot establish absence of values across configuration, plans, state, source control, logs and reports. See the [evidence limits](../reports/ALZ-18/key-vault-implementation.md#documentation-corrections-and-verification).

For accidental deletion, confirm the deleted object's identity and retention window, stop for owner authorization and verify access and configuration after any approved recovery. Recovery was not exercised. No temporary Development deployment, teardown, purge, promotion or state migration was needed.
