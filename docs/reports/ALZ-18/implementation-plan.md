# ALZ-18 — Deploy Centralized Azure Key Vault
## Current implementation plan — 28 December 2026

[ALZ-18](https://sjs-org.atlassian.net/browse/ALZ-18) and the owner's corrections govern this Workflow C amendment. Deploy directly to Management. This section replaces the historical execution sequence and acceptance matrix below. Preserve the original rationale, unchanged safeguards and earlier evidence. No temporary vault was deployed. No Development apply, destruction, purge, promotion or state migration is required.

### Decisions and completed work

- D01–D04 and D11. Retain the Management root, managed group dependencies, current tenant lookup, inherited provider, reusable child and three non-secret outputs. Reuse ALZ-17 preparation. Local authentication remains independent.
- D05–D09. Use the [Management examples and deployment checks](../../../platform/management/README.md) together. Target Management with independent Management backend key `platform-management.tfstate`. Create Standard `kv-alz-security` in the existing `rg-security` in `eastus2`. Check replacement name availability before deployment. Require Azure RBAC, 90-day soft delete and purge protection enabled at creation. Public access requires default `Deny`, bypass `None`, only verified approved public IPv4 /32 rules and no subnet rules.
- D13–D16 and D19. Keep both automatic recovery and purge flags false, registration disabled and the existing standardized typed inputs without defaults. Use the current [root](../../../platform/management/variables.tf) and [child](../../../modules/key-vault/variables.tf) declarations. Check supplied values explicitly. Retire the obsolete negative plans for absent validation blocks. Under [current engineering principles](../../engineering-principles.md), the owner runs all Terraform commands on the host.
- [Implementation evidence](key-vault-implementation.md) retains foundation and accepted group checks. The owner confirms Increment 4 host initialization, validation and planning passed and approved Increment 4. No repeat of the Development sequence is needed. The owner accepted Increment 5 and approved the replacement name after HTTP 409 `VaultAlreadyExists`. Management state tracks `rg-security` at `azurerm_resource_group.security`.

### Final results — 28 December 2026

The [owner-verified deployment record](key-vault-implementation.md#final-reconciliation--28-december-2026) supersedes earlier pending execution steps. The owner confirmed the approved rename to `sp-terraform` and verified Management authentication and RBAC changes. Costs were reviewed and accepted without a separate budget.

Sanity, formatting, validation and final name availability checks passed. The owner approved 2 additions, 0 changes and 0 deletions and separately authorized deployment. Terraform preserved `rg-security`, created the vault and owner assignment and released the lock. The follow-up plan showed no changes.

The owner verified vault settings, security, the owner role and approved-network access. The dummy test passed through deletion, leaving zero active secrets and one protected deleted record. The owner confirmed a second clean result after dummy deletion. Full exclusion across configuration, plans, state, source control, logs and reports remains unverified. See the [correction record](key-vault-implementation.md#documentation-corrections-and-verification) for evidence limits and the separate ALZ-16 disclosure review. The owner accepted the implementation. ALZ-18 remains open for documentation approval and task completion.

### Management execution sequence and Jira acceptance criteria

The following steps preserve the deployment procedure and review checkpoints. Completed operations do not need repeating.

1. **Configuration and approval.** Before dependent operations verify tenant, Management identity, required registrations, policy, group ownership, deleted names and effective permissions. Check group creation at subscription scope, group and vault management, deleted-vault discovery, role definition read and assignment read/write/delete at applicable scopes. Check deny assignments, conditions and activation. Development Contributor and container Storage Blob Data Contributor alone are insufficient. Independently confirm Entra blob list/read/write and lease access. Stop on missing authority.

   After authorization reconcile private inputs and backend together. Check overrides, history, exclusive ownership and leases. Initialize cleanly or obtain approval to reconfigure without migration. Verify cached backend, default workspace, locking and expected state. Review AzureRM 4.81.0 lock and schema, formatting in both paths, root validation and a fresh Management plan. Confirm the existing group is tracked. Verify the implemented `azurerm_role_assignment.owner_secrets_officer` in the root using `module.key_vault.id`, `var.owner_principal_id` and `var.owner_role_definition_name` (D10). Verify the owner independently of the deployer, check for duplicate grants and repeat validation and review.
2. **Deployment (D12).** Expect 2 additions, 0 changes and 0 deletions. Only `module.key_vault.azurerm_key_vault.central` and `azurerm_role_assignment.owner_secrets_officer` should be added. The Resource Group must remain unchanged. Stop for unexpected actions or ownership. Review the exact private plan, costs, fixed retention and irreversible purge protection. Obtain plan approval and separate grant and deployment authorizations. Invalidate stale plans. Verify Management resource IDs, settings, outputs and a clean plan. On failure preserve state and evidence and stop for owner direction. D17 temporary teardown is retired. Any destructive action requires separate approval.
3. **Effective access.** Verify Key Vault Secrets Officer for the owner only at vault scope, propagation, effective ACLs, client egress, DNS and HTTPS. Keep Terraform and sandbox identities free of new secret grants.
4. **Functional evidence (D18).** Separately authorize a non-sensitive dummy write, version-specific host GET and deletion in Management. Verify success without displaying values. Check exclusion from configuration, plans, state, source control, logs and reports. Verify protected deletion and 90-day retention without purge and repeat the clean plan check.
5. **Documentation.** Record sanitized access, deployment and validation results, limitations and approvals. See the [Management deployment tutorial](../../tutorials/management-key-vault-deployment.md) for the verified sequence. Preserve historical reports. Keep private identifiers out of Jira.
6. **Acceptance.** Obtain owner review of each increment, validation, implementation, documentation and final acceptance. Git operations remain with the owner.

## Historical approved baseline — superseded execution instructions

<details>
<summary>Original Stage 3 plan and D01–D19 for traceability only. Do not run these procedures.</summary>

**Workflow C · Stage 3 · Implementation planning · Approved by the project owner**

The project owner approved this plan and all 19 decisions (D01–D19) in original Jira comment 10246, now preserved in ALZ-18 comment 10252. The engineering reports are recorded in commit `93d2a1d`. Retain the approved plan permanently in Git under §19. All commands below are future procedures requiring the relevant approvals. No deployment evidence is claimed.

## 1. Executive summary

Use one Management root twice. Prove the reusable vault in Development, verify owner access from the approved host, remove the temporary infrastructure under separate authorization, then initialize against independent Management state and deploy permanently. Keep all secret content outside Terraform. The most consequential review is the pairing of subscription, backend key, retention and purge protection before each first apply. A wrong pairing can leave a protected vault in the wrong subscription or propose destruction of the wrong resources.

**Approved** covers the implementation plan and owner decisions D01–D19 (§21). **Verified** means local inspection or versioned source review as identified below. Plan approval does not authorize execution or Git changes. **Pending** means execution evidence or owner direction is required. Workflow C applies because this prepares an infrastructure implementation. Stage 3 concluded with owner approval. ALZ-16 operational readiness remains unverified.

## 2. Repository and documentation verification

### Current revision baseline

Read-only inspection in Docker Sandbox `alz` confirmed the direct workspace and Git root `/home/stef/Code/AzureLandingZone`, Git 2.47.3, branch `feature/ALZ-17-deploy-centralized-key-vault` and HEAD `6e50c66` (ALZ-17: Establish standardized engineering reporting conventions). Git history and the commit summary show only documentation changes since its parent `2c97eb9` in AGENTS.md, README.md, architecture, engineering principles and project instructions. No intervening Terraform changes.

Before revision, Git status showed no tracked changes or conflicts. The only untracked files were `docs/reports/ALZ-17/implementation-plan.md`, `docs/reports/ALZ-17/repository-analysis.md` and `sbxenv.yaml`. Directory listing confirmed only ignored `.directory` in the Management root and an empty child directory. These local checks establish no cloud, backend or ALZ-16 readiness.

The [implementation plan](implementation-plan.md) and [repository analysis](repository-analysis.md) now reside in `docs/reports/ALZ-18/`.

### Historical Stage 3 inspection

The following evidence and command limitations describe the original planning inspection after Stage 2 at `80ef1bd`. HEAD in this historical record means `2c97eb9`.

| Check | Original planning baseline |
|---|---|
| Workspace and Git root | `/home/stef/Code/AzureLandingZone`, direct workspace under the supplied mode test |
| Sandbox | `alz` from sandbox environment and kernel hostname, local user `agent`, shell `sh`, Git 2.47.3 |
| Branch | `feature/ALZ-17-deploy-centralized-key-vault` matches, no upstream shown |
| HEAD | `2c97eb9a6a583a072ec544c89336c723e75a3046` matches `2c97eb9`, “ALZ-17: Define subscription variable naming convention” |
| Before report | No staged or unstaged tracked changes or conflicts. Untracked Stage 2 analysis (original filename `ALZ-17-repository-analysis.md`) and `sbxenv.yaml`. Preserve both, `.sbx/` and ignored local files. |
| Stage 2 comparison | `git diff --stat 80ef1bd HEAD` shows only 19 added lines in engineering principles. The analysis itself now appears untracked. No intervening Terraform change. Remote synchronization unknown. |
| Targets | `platform/management/` contains ignored `.directory` only. `modules/key-vault/` empty. Seven tracked roots, no tracked vault resource or Terraform test file. Only tracked Management key reference found in architecture. No conclusion about Azure ownership. |

Inspection used local filesystem reads, Git status with optional locks disabled, rev-parse, log, diff, ls-files and grep. The hostname utility was unavailable, so kernel hostname was read directly. An initial abbreviated documentation preview closed the curl pipe early. Subsequent filtered provider reads succeeded. No Terraform, Azure CLI, Azure MCP, state, credential, installation, Jira write or mutating Git operation was used. Local inspection and report creation establish no operational authentication or permissions.

### Current references

| Reviewed source | Consequence |
|---|---|
| [AGENTS.md](../../../AGENTS.md) | Stage 3 plan contents, sequential approvals, sandbox, owner-only Git mutations and security requirements |
| [README](../../../README.md) | Both ALZ-16 and ALZ-17 in progress. Planned paths agree. |
| [Project instructions](../../project-instructions.md) | Jira governs criteria, evidence and decisions transfer explicitly, owner approves execution and reviews results. |
| [Architecture](../../architecture.md) | Decisions 001, 003, 006–008, 014–015 preserve Management storage, bootstrap ownership, role-based identifiers, sandbox and shared vault boundaries. |
| [Engineering principles](../../engineering-principles.md#subscription-variable-naming) | New subsection explicitly selects `target_subscription_id` for a root intentionally deployed across subscriptions. Keep designated subscription names elsewhere. Follow Root Module Initialization in §13. |
| [Docker Sandbox](../../docker-sandbox.md) | Setup and validation remain pending. Even initialization capable of creating state needs authorization. |
| [Stage 2 report](repository-analysis.md) | Prior findings retained. Its recommendations are historical. D01–D19 govern this plan. See §17 for report discrepancies. |

[Connectivity](../../../platform/connectivity/versions.tf) supplies the version pattern and its README the documentation structure. [Monitoring](../../../platform/monitoring/main.tf) demonstrates Resource Group references, explicit provider targeting, templates and typed variables. Its empty versions file and 5.0.1 lock remain out of scope. Follow [OIDC](../../../applications/jobassistant/github-oidc/main.tf) for named RBAC assignments and [bootstrap](../../../bootstrap/outputs.tf) for direct outputs. Bootstrap retains the storage resources. No existing root, subscription variable, OIDC configuration, application, network or state is to change.

## 3. Proposed directory structure

Paths relative to the repository. Both directories exist locally. Preserve their current contents.

```text
platform/management/
    README.md
    backend.tf.example
    versions.tf
    providers.tf
    variables.tf
    terraform.tfvars.example
    main.tf
    outputs.tf
    .terraform.lock.hcl       generated after authorized initialization
modules/key-vault/
    README.md
    versions.tf
    variables.tf
    main.tf
    outputs.tf
```

No separate test root. No removals. The tree lists proposed deployment and module files. Approved reports are included separately in §20. Later documentation reconciliation is subject to §19. Root-local `backend.tf`, `terraform.tfvars`, `.terraform/` and `*.tfplan` remain ignored and access-restricted under existing rules. Check ignore coverage before use. Exclude local data and unapproved drafts from staging.

## 4. File responsibilities

| File | Management root | Key Vault child |
|---|---|---|
| README.md | Purpose, placement, phase pairing, execution gates, recovery and state | Purpose, contract, usage, inheritance, lifecycle and caller responsibilities |
| versions.tf | Terraform and AzureRM source and constraints | Compatible requirements only |
| providers.tf | Default AzureRM configuration, subscription and lifecycle features | Absent |
| backend.tf.example | Sanitized AzureRM backend template for local copy | Absent |
| variables.tf | Typed deployment contract, descriptions and checks | Typed reusable vault contract and checks |
| terraform.tfvars.example | All required inputs, safe placeholders, one coherent phase example with alternate values documented | Absent |
| main.tf | Resource Group, client configuration lookup, module call and owner assignment | One Key Vault and inline ACLs |
| outputs.tf | Three direct module exports | Three direct resource exports |
| .terraform.lock.hcl | Review selected version, source and checksums, retain across phases | No independent initialization or lock |

## 5. Approved input contract (D15)

All rows required, **no defaults**, `nullable = false`. R = root, C = child. Shared rows declare the same type and name in both. Child receives references as specified in §7. Descriptions below are proposed declaration text. Use snake_case, description before type, aligned assignments and concise rationale comments. Do not pass an environment name, secrets, credentials or backend values as module inputs.

| Interface and name | Type | Description | Validation |
|---|---|---|---|
| R target_subscription_id | string | Azure subscription ID for the target deployment. | Canonical nonzero GUID, compare independently to approved phase |
| R+C resource_group_name | string | Name of the Resource Group for the Key Vault. | 1–90 characters, Azure allowed characters, no final period, no surrounding whitespace |
| R+C location | string | Azure region where the Key Vault is deployed. | R eastus2, C nonblank Azure region |
| R+C key_vault_name | string | Globally unique name of the Key Vault. | 3–24 ASCII letters, digits and hyphens, letter first, alphanumeric last, no consecutive hyphens |
| C tenant_id | string | Microsoft Entra tenant ID for Key Vault authorization. | Canonical nonzero GUID from verified provider context |
| R+C sku_name | string | Service tier of the Key Vault. | R standard, C standard or premium per provider |
| R+C rbac_authorization_enabled | bool | Whether Azure RBAC authorizes Key Vault data access. | Require true for this contract |
| R+C soft_delete_retention_days | number | Days that deleted vaults and objects remain recoverable. | Integer 7–90, R restrict to 7 or 90 |
| R+C purge_protection_enabled | bool | Whether early permanent deletion is blocked. | Explicit boolean, compare phase pair before apply |
| R+C public_network_access_enabled | bool | Whether the public Key Vault endpoint is enabled. | R true, C boolean |
| R+C network_acls_default_action | string | Action for unmatched Key Vault network requests. | R Deny, C Deny or Allow |
| R+C network_acls_bypass | string | Services exempt from Key Vault network rules. | R None, C None or AzureServices |
| R+C network_acls_ip_rules | list(string) | Approved public IPv4 addresses for Key Vault access. | R nonempty, unique individual addresses, see §10 |
| R+C network_acls_virtual_network_subnet_ids | list(string) | Subnet IDs allowed through the Key Vault firewall. | R length zero, C empty or well-formed Azure subnet resource IDs |
| R owner_principal_id | string | Microsoft Entra object ID of the project owner. | Canonical nonzero GUID, verify user and tenant |
| R owner_role_definition_name | string | Built-in Key Vault role assigned to the project owner. | Exactly Key Vault Secrets Officer |

Use anchored GUID checks, string length and character checks, integer comparison with floor, membership checks and actionable validation messages. Reject null list elements. Validate each variable independently for Terraform 1.8 compatibility. Review combinations against §12 outside variable validation. The provider's broader child enums confer no approval for alternate deployments. Verify implementation against these approved bounds. Backend fields are separate initialization settings in §6. Soft delete itself has no toggle.

## 6. Provider and backend strategy

**D03–D06.** Both versions files declare Terraform `>= 1.8.0` and `hashicorp/azurerm` `~> 4.0` (4.x). Use one unaliased root provider with `subscription_id = var.target_subscription_id`. Inherit it implicitly. No provider block, authentication configuration, tfvars or backend in the child. No AzureAD dependency. Use only the ALZ-16 approved external authentication mechanism once verified. Verify the tenant and subscription of the actual provider identity separately from CLI context.

**Approved safeguards (D13–D14).** Configure root features as in §11. Set `resource_provider_registrations = "none"` to avoid the 4.x legacy automatic registration behavior during planning. Check required namespaces beforehand. Missing registration requires a separate owner decision. Do not relax Resource Group deletion checks. Review support in the actual lock. No upgrade of other roots.

Use the existing bootstrap-managed Management Storage Account and Resource Group. Follow [backend template precedent](../../../platform/monitoring/backend.tf.example) with literal local `resource_group_name`, `storage_account_name`, `container_name` (expected `tfstate`, verify) and `key`. Explicitly bind backend subscription context to Management independently of the provider, using backend `subscription_id` where applicable to the verified authentication method. Prefer approved Entra data-plane access if available. Confirm backend authentication settings against the installed Terraform version before use. Never embed access keys, SAS or tokens. Templates use placeholders for local identifiers. Backend initialization cannot use root variables.

Use only the default workspace. Check local overrides, cached backend metadata, workspace selection, plan files and competing sessions before any operation. Verify storage identity, exact key and live/deleted/versioned blob history with authorized metadata reads before first use. A missing live blob alone cannot prove availability. Stop for unknown ownership, leases, inaccessible history, existing unmanaged state or local state. Recheck immediately before init and plan. Allow subsequent access only to the expected owned state. Keep locking enabled. Do not pull raw state, migrate, copy, import, force-unlock or delete blobs. Switch paired local files together and use `terraform init -reconfigure` without migration. Verify the active cached backend against the selected non-sensitive fields privately before any state command. Invalidate earlier plans on every switch.

## 7. Resource definitions and dependencies

1. Root `azurerm_resource_group.security` takes name and location from root inputs. Require a new dedicated group. Existing ownership stops creation.
2. Root `data.azurerm_client_config.current` supplies only its tenant ID to the module. Compare effective tenant to the approved directory. Do not infer the owner from the deployer.
3. Root `module.key_vault` uses `../../modules/key-vault`. Pass `azurerm_resource_group.security.name` and `.location` and `data.azurerm_client_config.current.tenant_id`. Forward other shared rows directly from matching variables.
4. Child `azurerm_key_vault.central` maps `key_vault_name` to `name`, the other identity, SKU, authorization, retention, purge and public access inputs to like-named arguments, and network settings to §10. No access policies, contacts, keys, certificates, secrets or secret lookups.
5. Root `azurerm_role_assignment.owner_secrets_officer` consumes the module ID. Attribute dependencies order creation and reverse deletion without explicit depends_on. No additional resources, diagnostic settings or remote-state data sources.

## 8. Output contract

| Child | Child source | Root export from matching module output | Purpose |
|---|---|---|---|
| id | azurerm_key_vault.central.id | key_vault_id | ARM identity and RBAC scope |
| name | azurerm_key_vault.central.name | key_vault_name | Client and inventory verification |
| vault_uri | azurerm_key_vault.central.vault_uri | key_vault_uri | Actual service endpoint |

Add descriptions. No constructed URI, principal output, credentials or secret values. Treat infrastructure identifiers as private operational evidence when reporting.

## 9. Azure RBAC

Use existing infrastructure rights. Verify group and vault read/write/delete at the appropriate scopes, deleted-vault discovery, role definition read, assignment read/write/delete, policy, deny assignments, conditions, PIM activation and effective scope. Verify backend list/read/write and lease capability independently without testing writes during discovery. A role listing alone cannot prove effective rights.

Set `scope = module.key_vault.id`, `principal_id = var.owner_principal_id`, `role_definition_name = var.owner_role_definition_name`. Let AzureRM generate the assignment GUID. Verify the exact built-in role and existing direct and inherited grants. Stop for duplicates or ambiguous identity. The owner role permits secret operations including destructive ones. Authorization for actual operations remains separate. Allow bounded propagation retries. Never grant Terraform secret access for provisioning. If identities overlap, disclose effective access and review before execution. Defer Secrets User and sandbox credential retrieval to ALZ-16.

## 10. Network access

Set public access explicitly. Forward each §5 network input from the root to the child under the identical name. Inside the child, map the inputs to AzureRM arguments as follows.

```hcl
network_acls {
  default_action             = var.network_acls_default_action
  bypass                     = var.network_acls_bypass
  ip_rules                   = var.network_acls_ip_rules
  virtual_network_subnet_ids = var.network_acls_virtual_network_subnet_ids
}
```

Deny unmatched traffic, no trusted-service bypass, no subnet rules. No Private Endpoint, DNS or network build.

D15 requires canonical single-host IPv4 /32 rules. Validate dotted decimal via Terraform IPv4 CIDR parsing, require /32, reject duplicates, private, loopback, link-local, unspecified and reserved ranges. Independently verify public routability and exact owner allowlist, NAT, VPN and proxy paths per client. Compare effective addresses after Azure normalization. Verify DNS and HTTPS from authorized paths. Reconfirm changing egress before each test. A control-plane success does not prove data-plane access. Never widen the firewall to diagnose a failure.

## 11. Secret protection and provider evidence

**Historical provider review.** No Management lock has been generated. HashiCorp AzureRM [4.81.0 vault arguments](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/r/key_vault.html.markdown), [implementation](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/internal/services/keyvault/key_vault_resource.go), [features](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/guides/features-block.html.markdown), [provider](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/index.html.markdown), [Resource Group](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/r/resource_group.html.markdown), [client configuration](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/d/client_config.html.markdown) and [role assignment](https://github.com/hashicorp/terraform-provider-azurerm/blob/v4.81.0/website/docs/r/role_assignment.html.markdown) support §§6–10. Required vault arguments are name, location, resource_group_name, tenant_id and sku_name. Within ACLs both bypass and default_action are required. Use `rbac_authorization_enabled`, avoiding deprecated `enable_rbac_authorization`. Earlier 4.x schemas may differ. Recheck selected version and minimum compatibility before accepting the lock. Seek approval for any constraint change.

- Provider create enables soft delete. Set 7 or 90 explicitly. Azure retention is fixed after configuration. The provider rejects changes to established retention and disabling enabled purge protection. Review these before creation. Never transition by updating the temporary vault.
- In root `features` → `key_vault`, set **both** `recover_soft_deleted_key_vaults = false` and `purge_soft_delete_on_destroy = false` for both phases. Both default true in the reviewed version. An empty features block conflicts with controlled recovery and separate purge authorization. Per-object flags are irrelevant without Terraform-managed objects.
- The provider can tolerate forbidden deleted-vault lookup during creation. Require independent evidence. Refresh can call the certificate contacts endpoint even without contacts. The reviewed implementation tolerates 403/404 there but other connectivity failures can break refresh. Verify sandbox endpoint routing without adding secret rights.
- Soft deletion reserves names. Purge protection prevents early purge during retention, including permanent dummy objects. Disabling protection for Development allows separately authorized purge only. Record scheduled expiry and recovery implications.

## 12. Approved phase matrix

| Setting | Temporary | Permanent |
|---|---|---|
| Resource subscription | Development | Management |
| Management backend key | `platform-management-development.tfstate` | `platform-management.tfstate` |
| Resource Group | rg-security-test | rg-security |
| Vault | kv-alz-test | kv-alz-management |
| Region and SKU | East US 2 / eastus2 / standard | East US 2 / eastus2 / standard |
| RBAC and owner role | true / Key Vault Secrets Officer | true / Key Vault Secrets Officer |
| Soft delete and retention | enabled / 7 days | enabled / 90 days |
| Purge protection | false | true |
| Public access / default / bypass | true / Deny / None | true / Deny / None |
| IP rules / subnet IDs | verified approved public IPv4 only / [] | verified approved public IPv4 only / [] |

Supply actual subscription and owner IDs privately after verification. No environment branching or hard-coded deployment selection in HCL.

## 13. Incremental implementation sequence

Follow [Root Module Initialization](../../engineering-principles.md#root-module-initialization) in order. Stop after each meaningful increment for evidence review and explicit approval. Approving this report does not authorize command execution.

1. **Foundation.** Reconfirm scope, Jira criteria, branch, working tree and preflight. Reuse the existing root directory. Create the eight standard files in §3, excluding the generated lock. Leave main and outputs empty. Populate README, backend template, versions, providers, variables and example values in that order. Review documentation and placeholder safety before dependent work.
2. **Local preparation and initialization.** After authorization verify neither destination exists, copy backend.tf.example to backend.tf and terraform.tfvars.example to terraform.tfvars. Populate the temporary pair privately. Verify §14A, obtain backend initialization and dependency download authorization, run initial init, review lock and schema, then validate the empty foundation. Expect no infrastructure changes. Stop if existing resources appear.
3. **Resource Group.** Add the single group and run §14B. Expect one addition against empty state. Review before continuing. If the owner authorizes an isolated apply, verify the group and a clean follow-up plan before proceeding. Otherwise retain the pending addition in cumulative plans.
4. **Representative vault.** Prepare child README and contract, versions, vault and outputs, then root client lookup, module call and outputs as one testable increment. Rerun init for local module discovery on the same verified backend. Format both paths, validate through root and review one new vault plus any pending group. Stop for review. No second instance or repeated pattern before successful verification and a clean plan.
5. **Owner assignment.** Add the one vault-scoped grant, revalidate and review the cumulative plan. Prefer one authorized Development deployment of all pending additions. Require separate grant authorization even when bundled in the same plan. If staged applies are requested, repeat the full review, apply and clean-plan checks for each.
6. **Prove and promote.** Check §15 before chargeable work. Complete §§14C–D in Development, obtain validation acceptance, then execute §16 under separate authorization. Proceed to §14E only after cleanup acceptance. Follow with implementation review, documentation reconciliation and formal acceptance. Any newly discovered risk, change or failed check stops dependent work for owner direction.

## 14. Validation runbook

**Future only.** Use Bash in `alz`, working directory `/home/stef/Code/AzureLandingZone/platform/management` throughout unless marked host. Execute one command at a time after its gate. No unattended sequence. Confirm vendor syntax for installed versions. Use private terminals with tracing, debug logging and session capture disabled. Protect generated files and never paste raw plans, state, identifiers or secret responses into reports. Record sanitized results, time, versions, phase, approvals and exact differences.

### A. Readiness and ownership gate

Require accepted ALZ-16 evidence for Codex, Git, Terraform, Azure CLI, Azure MCP read-only controls, integrations, approved authentication, provider acquisition, workspace isolation and network access. Check effective agent permissions and approval configuration. Verify branch and all local changes, including ignored target files. Confirm cost approval, provider availability, policy and region restrictions, locks, network and tenant. No host fallback for Terraform. No changes as a readiness test.

For proposed commands prepopulate private shell variables with verified non-secret identifiers. TARGET is the phase subscription ID, MGMT the backend subscription ID, RG and VAULT the phase names, STORAGE the verified Management account, STATE_KEY the exact phase key, DEPLOYER and OWNER the respective Entra object IDs. Verify that container is tfstate first. Use a CLI identity authorized for each read. Check actual Terraform and backend identities separately when they differ. Prevent empty substitutions with Bash unset-variable checks and verify nonempty values before use.

```bash
pwd
git --no-optional-locks status --short --branch
git rev-parse HEAD
git check-ignore backend.tf terraform.tfvars review.tfplan
terraform version
az version
az account show --subscription "$TARGET" --query '{subscription:id,tenant:tenantId,state:state}' -o table
az account show --subscription "$MGMT" --query '{subscription:id,tenant:tenantId,state:state}' -o table
az role assignment list --subscription "$TARGET" --assignee-object-id "$DEPLOYER" --scope "/subscriptions/$TARGET" --include-inherited --query '[].{role:roleDefinitionName,scope:scope}' -o table
az provider show --subscription "$TARGET" --namespace Microsoft.KeyVault --query registrationState -o tsv
az group exists --subscription "$TARGET" --name "$RG"
az keyvault list --subscription "$TARGET" --query "[?name=='$VAULT'].name" -o tsv
az keyvault list-deleted --subscription "$TARGET" --query "[?name=='$VAULT'].name" -o tsv
az rest --method post --url "https://management.azure.com/subscriptions/$TARGET/providers/Microsoft.KeyVault/checkNameAvailability?api-version=2023-07-01" --body "{\"name\":\"$VAULT\",\"type\":\"Microsoft.KeyVault/vaults\"}" --query nameAvailable -o tsv
az storage blob exists --auth-mode login --subscription "$MGMT" --account-name "$STORAGE" --container-name tfstate --name "$STATE_KEY" --query exists -o tsv
```

Expect matching root, approved commit and changes, ignored local paths, supported versions, enabled accounts, verified effective rights, Registered namespace, absent new group, no active or deleted match, true global availability and false first-use blob existence. The availability POST is a read-only query for Azure public cloud. Verify cloud and API version first. [Azure CLI source](https://github.com/Azure/azure-cli/blob/dev/src/azure-cli/azure/cli/command_modules/keyvault/custom.py) implements check-name for managed HSMs. Do not use that result for vaults. Check both subscriptions, relevant deleted inventories and storage history through approved metadata inspection. Validate group memberships, restricted grants and role conditions beyond CLI listings. A denial or incomplete inventory is inconclusive. Repeat ownership checks against expected resources after partial applies.

### B. Initialization and incremental validation

Initial authorized root only, after local copies and preflight. Inspect schema in a private viewer for §11 fields, nested blocks, feature names, output attributes and type/required flags. Compare defaults and behavior with the selected tag. Review lock diff. Reject unexpected dependencies. Repeat plain init after adding the child.

```bash
terraform init
terraform workspace show
terraform providers
terraform providers schema -json | less
terraform state list
```

Expect default workspace, one AzureRM provider source across root and child once wired, and no managed addresses initially. An absent first state may be reported separately. Confirm against storage metadata before treating it as new. Do not ignore arbitrary state errors. If less is unavailable use an approved existing viewer.

After each increment format the changed paths only, omitting child commands until populated. Review example files manually because example suffixes are skipped. Use a fresh protected plan filename per review, never overwrite existing evidence.

```bash
terraform fmt
terraform fmt ../../modules/key-vault
terraform fmt -check
terraform fmt -check ../../modules/key-vault
terraform validate
terraform plan -input=false -detailed-exitcode -out=review.tfplan
terraform show review.tfplan
```

Expect successful checks, no outstanding formatting differences, valid configuration and the increment's exact additions. Plan status 0 means no changes, 2 means differences requiring review, 1 means failure. No edits, replacements or deletions in a fresh creation plan. Review output changes, unknowns, actual target and state pairing, roles, exposure, protection, policy and costs. Confirm each value in §12. Check unchanged roots with read-only Git diff and status. No project unit runner is established. Once all relevant validations are present, D19 requires isolated negative plans using command-line overrides on the authorized Development root only, without saving or applying them.

```bash
terraform plan -input=false -var='soft_delete_retention_days=6'
terraform plan -input=false -var='network_acls_default_action=Allow'
terraform plan -input=false -var='network_acls_ip_rules=["0.0.0.0/0"]'
terraform plan -input=false -var='network_acls_bypass=AzureServices'
terraform plan -input=false -var='network_acls_virtual_network_subnet_ids=["invalid"]'
terraform plan -input=false -var='owner_role_definition_name=Owner'
terraform plan -input=false -var='target_subscription_id=invalid'
terraform plan -input=false -var='key_vault_name=invalid--name'
```

Each must fail on its corresponding input validation. Record the offending variable and sanitized diagnostic for each case. Never apply a negative test, even if it unexpectedly succeeds. A backend or authentication failure proves nothing about validation. Rerun the unmodified positive plan for final review. No new testing dependency proposed.

### C. Temporary Development deployment and verification

Review the final saved plan in the correct phase. Expect three managed creations from empty state or exactly the remaining approved subset. Obtain distinct approval of costs, protection settings, deployment and role grant. Reconfirm unchanged code, inputs, backend, active identity and plan custody. Saved-plan apply can execute immediately. Discard stale approvals and regenerate on change.

```bash
terraform apply review.tfplan
terraform state list
terraform output -raw key_vault_id
terraform output -raw key_vault_name
terraform output -raw key_vault_uri
az group show --subscription "$TARGET" --name "$RG" --query '{name:name,location:location}' -o table
az keyvault show --subscription "$TARGET" --resource-group "$RG" --name "$VAULT" --query '{id:id,region:location,tenant:properties.tenantId,uri:properties.vaultUri,sku:properties.sku.name,rbac:properties.enableRbacAuthorization,soft:properties.enableSoftDelete,days:properties.softDeleteRetentionInDays,purge:properties.enablePurgeProtection,public:properties.publicNetworkAccess,acl:properties.networkAcls}' -o json
VAULT_ID=$(terraform output -raw key_vault_id)
az role assignment list --subscription "$TARGET" --scope "$VAULT_ID" --assignee-object-id "$OWNER" --query '[].{role:roleDefinitionName,scope:scope,principal:principalId}' -o table
terraform plan -input=false -detailed-exitcode
```

Verify VAULT_ID is nonempty and matches the independent Azure response before use. Require three managed addresses from §7, allowing the client data source. Match all outputs and actual settings to §12, including every firewall rule, tenant, owner and exact scope. Resolve omitted Azure fields using authoritative API semantics before acceptance. Review inherited permissions separately. Expect follow-up exit 0. Stop on unexpected drift.

### D. Functional verification without secret disclosure

**Approved external client (D12, D16).** The owner workstation is authorized only as a Key Vault client for the version-specific retrieval test. Verify the session and obtain execution authorization for the specific phase. Keep Terraform, deployment, other development and Azure verification in `alz`. No host fallback. Identify an authorized owner session in `alz` for separately approved dummy creation and deletion. If unavailable, stop for owner direction. D16 excludes host writes and deletion. Never transfer owner credentials into the sandbox for this test.

Use a unique approved disposable DUMMY name, previously absent from active and deleted secret inventories. Confirm the exact vault URI, approved tenant, account, egress and RBAC in each session. Set TARGET, VAULT and DUMMY independently on the host. Commands can run from any private directory on the host. Use only generated non-sensitive data. Confirm CLI output suppression and no command tracing, debug, telemetry payload capture or shared logs. Do not print the value, use a literal, store it in Terraform or pass it in process arguments.

1. After separate write approval, use an authorized Bash session with /dev/stdin and a verified CLI supporting file input. Generate a disposable random text payload in memory. Record only the returned version ID privately. Confirm the command succeeded and ID matches the intended vault and name.
2. On the authorized host, use the returned version component as VERSION. A successful secret GET with nonempty content returns only true. Verify the requested version against the set response privately before the GET. An error, empty result or false fails the test.
3. While present, review Terraform source, module interfaces, plan and state **addresses only** for absence of secret resources, data sources, values and outputs. Require a clean plan. Never dump state to search for the dummy.
4. After separate deletion approval, delete only that new dummy, confirm active GET returns specifically SecretNotFound and verify the deleted record. Suppress all value-bearing output. Retry briefly for propagation. A 403 is not evidence of deletion. Leave soft-deleted objects to expire. Run another clean plan.

```bash
set -o pipefail
python3 -c 'import secrets,sys; sys.stdout.write(secrets.token_urlsafe(24))' | az keyvault secret set --subscription "$TARGET" --vault-name "$VAULT" --name "$DUMMY" --file /dev/stdin --encoding utf-8 --query id -o tsv
```

Host GET only, after the host gate

```bash
az keyvault secret show --subscription "$TARGET" --vault-name "$VAULT" --name "$DUMMY" --version "$VERSION" --query 'length(value) > `0`' -o tsv
```

Approved owner cleanup session

```bash
az keyvault secret delete --subscription "$TARGET" --vault-name "$VAULT" --name "$DUMMY" -o none
az keyvault secret show --subscription "$TARGET" --vault-name "$VAULT" --name "$DUMMY" -o none
az keyvault secret show-deleted --subscription "$TARGET" --vault-name "$VAULT" --name "$DUMMY" --query name -o tsv
```

Use §14C follow-up plan and state list in alz. Verify CLI file handling against the installed release before use. [Azure CLI parameters](https://github.com/Azure/azure-cli/blob/dev/src/azure-cli/azure/cli/command_modules/keyvault/_params.py) document file and encoding options. If the stream is unsupported stop for an approved alternative. Optional authorized negative test from an existing unlisted client should show a firewall-specific denial with valid identity. Do not create a client or change network rules to perform it.

### E. Permanent Management promotion

Only after §16 cleanup acceptance, update both ignored files to the permanent column. Recheck identity, all preflight evidence, both keys, lock selection, global name, egress, permissions, protection and budget. Obtain fresh backend authorization. From the same root run

```bash
terraform init -reconfigure
terraform workspace show
terraform state list
```

Verify cached Management key before listing. Expect default and no temporary addresses or existing unowned state. After reconfiguration, repeat the schema, formatting, validation and positive plan checks in §14B, then §§14C–D with the reviewed permanent inputs, fresh plan filename and separate Management approvals. No Development negative overrides here. Expect three additions, 90 days, purge protection enabled, independent Management resource IDs, owner access and exit 0 after deployment and functional cleanup. D18 accepts soft-delete retention of the non-sensitive Management dummy after authorized deletion. Verify its deleted record and document the 90-day retention and purge protection. Preserve permanent infrastructure and both state histories. Never run the temporary destruction workflow against Management.

## 15. Costs

Before each deployment or chargeable test check current East US 2 [Key Vault pricing](https://azure.microsoft.com/pricing/details/key-vault/) against the subscription offer, currency and budget. Estimate Standard secret operations from set, GET, verification, retries and cleanup using the published transaction unit rate. Include ongoing client volume, applicable storage transactions and retained backend history, network charges and any policy-driven services. No Premium keys, private networking or extra monitoring proposed. Record assumptions, owner spending limit, temporary lifetime and actual cost review once billing data settles. No live prices or zero-cost claim. Stop if cost or policy impact is unknown or exceeds approval.

## 16. Temporary destruction, recovery and failure handling

1. After successful Development checks verify exact temporary pair, resource IDs, state ownership, dummy cleanup, locks, dependent clients and contents. Use `az resource list --subscription "$TARGET" --resource-group "$RG" --query '[].type' -o tsv` plus owner inventory of resource IDs and vault object metadata. Stop for any unrelated items, new dependencies or uncertain ownership. Group deletion can cascade. Verify provider safeguards and absence of permanent resources.
2. With permission to plan destruction run the following from the root. Review exactly the owner assignment, temporary vault and group for destruction in dependency order, plus output removal. No purge, other resources or state deletion.

```bash
terraform plan -destroy -input=false -out=development-destroy.tfplan
terraform show development-destroy.tfplan
```

3. Obtain **distinct destruction and permission removal authorizations** for the exact plan. Recheck phase, locks and plan freshness. Only then execute the irreversible loss of active access and resources.

```bash
terraform apply development-destroy.tfplan
terraform state list
az group exists --subscription "$TARGET" --name "$RG"
az keyvault show-deleted --subscription "$TARGET" --name "$VAULT" --location eastus2 --query '{name:name,purgeDate:properties.scheduledPurgeDate}' -o table
terraform plan -destroy -input=false -detailed-exitcode
```

4. Expect no managed addresses, group false, active vault absent, assignment gone and recoverable temporary vault with scheduled expiry. Confirm no unexpected residual resources or charges and destroy-plan exit 0. A normal plan against unchanged configuration would propose recreation. Never apply it. Retain independent empty state. Protect or dispose of saved plans under approved retention procedures.
5. D17 approves natural expiry of the soft-deleted Development vault after seven days. Record remaining name reservation, scheduled purge and follow-up owner. Present the scheduled expiry and residual name reservation for owner cleanup acceptance before promotion. Only if immediate purge is necessary, stop for separate authorization of the exact deleted Development vault, authority and irreversible loss of all recoverable contents. Reverify subscription, name, location, deleted ID and protection. Only an authorized operator may then use `az keyvault purge --subscription "$TARGET" --name "$VAULT" --location eastus2` and recheck deleted inventory and availability. Never purge to resolve unknown ownership. No permanent purge.
6. On partial apply, failed destroy, unexpected provider behavior or interrupted state write, freeze operations. Protect diagnostics and any local recovery state, compare Azure inventory with authorized backend metadata and state addresses, identify lock holder, review a fresh plan and request owner direction. No blind retries, manual state edits, force unlock or opportunistic imports. For accidental deletion preserve the recovery window, confirm original tenant, subscription, group and location, obtain separate recovery approval, restore through the approved Azure process and reconcile state only under an approved plan. Recheck RBAC assignments and integrations that may require recreation, ACLs, protection, outputs and clean plan. Purged or expired data cannot be recovered through soft delete.

## 17. Risks, dependencies and decisions still needed

| Issue | Impact and decision before affected work |
|---|---|
| External client execution | D16 establishes the GET boundary. Verify owner session, CLI behavior, approved egress and RBAC. Confirm the operator and sandbox session for separate write and deletion approvals. |
| ALZ-16 pending | Blocks dependent execution. Confirm identities, tool versions, provider downloads, backend authentication, permissions, network and integration readiness. |
| Provider defaults and version range | Empty features can recover or purge, automatic registration can write, older schemas may lack the current RBAC spelling. Verify D13–D14 against the selected release before use. Leave Monitoring untouched. |
| Phase-specific values and ownership | Confirm IDs, tenant, public IPv4 allowlists, RG and global name availability, policy compatibility, state keys and exclusivity. No silent rename, import or security relaxation. |
| Recovery and cleanup | Verify scheduled expiry and deleted-object evidence under D17–D18. Policy forcing protection on Development conflicts with D08 and requires owner resolution. |
| Readiness of references | During the original planning inspection, Microsoft Learn requests returned HTTP 403 pending sandbox approval. Alternate Microsoft documentation paths returned 404. Provider reference and CLI source checks succeeded. Revalidate [soft delete](https://learn.microsoft.com/azure/key-vault/general/soft-delete-overview), [network rules](https://learn.microsoft.com/azure/key-vault/general/network-security), [secret commands](https://learn.microsoft.com/cli/azure/keyvault/secret), [backend authentication](https://developer.hashicorp.com/terraform/language/backend/azurerm) and pricing before execution. [Terraform init](https://developer.hashicorp.com/terraform/cli/commands/init) documents reconfiguration. |
| Evidence scope | Jira text was not independently retrieved. Confirm the supplied criteria against the authoritative issue before implementation. Tutorial location, naming and format, unit test expectations and additional security tooling remain for owner review. |

D01–D19 are settled. Operational checks and individual execution approvals remain open.

**Historical report discrepancy.** The [Stage 2 analysis](repository-analysis.md) §9 describes a temporary, untracked report. Its repository-root-relative links (including §4 links to architecture) resolve incorrectly from the current directory. Preserve the historical evidence. Before committing that report, seek owner direction on a separately authorized link and status clarification. The current reporting standard governs retention. This discrepancy does not block planning.

No additional exception assumed. No change to existing standards proposed. If provider behavior, policy or authoritative criteria differ, stop, document the conflict and obtain approval for a revised plan.

## 18. Owner checkpoints

- Review Stage 3 scope, implementation of the approved contract, safeguards and tests, documentation and decisions above. Explicitly authorize Stage 4 separately.
- Accept readiness evidence and authorize dependent commands, downloads, local configuration and any backend initialization or writes. Review each increment before the next.
- Approve each phase's reviewed plan, costs and protection settings. Obtain independent authorization for each deployment, permission grant/removal, dummy write/delete and host operation. Plan review alone permits no apply.
- Accept Development validation before destruction. Separately authorize destruction, any purge or recovery and accept cleanup before promotion. Repeat approvals for Management.
- Review Stage 5 evidence, approve Stage 6 implementation and Stage 7 documentation, then verify Stage 8 deliverables, Git and Jira status. Owner performs all state-changing Git operations. No approval extends to unrelated work.

## 19. Documentation and tutorial requirements

Use purpose, Resources, Prerequisites, Deployment and Terraform State in both READMEs. Include interfaces, examples with placeholders, state ownership, default workspace, phase matrix, no-migration switch, provider safeguards, security boundaries, troubleshooting, cleanup and costs. Document the child as called by a root. Reconcile against verified execution. Review project README status and architecture for required updates only after evidence and approval. Preserve historical analysis, existing standards and ALZ-16 documentation.

### Permanent engineering records

Follow [Engineering Reports](../../engineering-principles.md#engineering-reports) and [Report File Management](../../../AGENTS.md#11-report-file-management). Keep applicable Workflow C reports as Markdown in `docs/reports/ALZ-18/` with lowercase, hyphen-separated filenames and no repeated issue key. Preserve findings, decisions and rationale, approvals, deviations, limitations and sanitized validation evidence. Distinguish proposed work from observed results. Obtain owner review and explicit approval before committing each report. Retain approved reports permanently in version control, preserve their history and reference them in Jira ALZ-18 through an authorized update. Exclude temporary working notes and sensitive information.

### Implementation tutorial and handoff

Use approved reports and verified execution evidence as source material. Confirm tutorial location, naming and format with the owner before writing. Explain what was built, why, and how D01–D19 shaped the implementation. Cover module inheritance, managed references, state isolation, RBAC, firewall behavior, soft deletion and purge protection. Include prerequisites, versions, directories, ordered steps, sanitized commands and configuration, phase transitions and authorization checkpoints. Compare expected and observed results for each phase, including negative tests, host retrieval, Terraform exclusion, dummy cleanup, destruction, recovery procedures and final clean plans. Include pricing assumptions, estimates and available actual costs, troubleshooting symptoms, causes, resolutions and lessons learned. Identify unexecuted procedures explicitly. Exclude raw state, secrets and private identifiers.

Prepare PR Summary, Changes and Validation, Jira closing evidence and approved project-source synchronization after review.

## 20. Proposed owner Git boundaries

| Commit message | Content after successful review |
|---|---|
| ALZ-17: Record repository analysis and implementation plan | Approved `repository-analysis.md` and `implementation-plan.md` under §19, after addressing §17 with the owner |
| ALZ-18: Initialize the Management deployment root | Standard foundation, sanitized templates, initial README and verified root lock |
| ALZ-18: Manage the security Resource Group | Root group with reviewed plan |
| ALZ-18: Deploy a reusable RBAC-enabled Key Vault | Child, documentation, root invocation and outputs |
| ALZ-18: Assign vault-scoped secret management to the project owner | Root assignment and associated documentation |
| ALZ-18: Document verified deployment and recovery procedures | Approved final documentation and tutorial at the agreed location |
| ALZ-18: Record validation and implementation results | Approved `validation-report.md`, `implementation-review.md` and `implementation-report.md` as applicable under §19 |

Owner reviews explicit paths and diffs before staging. Commit only reviewed, approved paths. Exclude unrelated work, drafts, local values and saved Terraform plans. Provide exact path-specific Git commands later against the actual approved changes. No push, PR, merge or Jira change in Stage 3.

## 21. Decision traceability

Derived from the supplied approved decisions. All implementation evidence is pending. These rows do not assert independent Jira verification.

| Decision | Acceptance evidence required | Sections |
|---|---|---|
| D01 | Same root and reusable child used in both phases, no test root | 3–4, 13–14 |
| D02 | Group in root, module receives both managed attributes | 7, 14C |
| D03 | Reviewed constraints, lock and schema, Monitoring unchanged | 2, 6, 11, 14B |
| D04 | Root-only configuration and inherited provider | 4, 6, 14B |
| D05 | Independent Management keys, prechecks, reconfiguration and preserved histories | 6, 12, 14A/E, 16 |
| D06 | Explicit target variable and verified subscription per phase, existing names preserved | 2, 5–6, 14A |
| D07 | Exact names, placement, Standard SKU and RBAC from Azure | 7, 12, 14C |
| D08 | Effective soft delete, retention, protection and no implicit recovery or purge | 11–12, 14C, 16 |
| D09 | Actual ACLs match approved clients, endpoint access verified | 10, 14C–D |
| D10 | Owner grant at vault scope, no extra Terraform rights or sandbox grant | 9, 14C–D |
| D11 | Three matching non-secret outputs per interface | 8, 14C |
| D12 | Readiness, cost, authorized Development proof, host GET, dummy cleanup, Terraform exclusion, destroy checks and permanent clean plan | 13–18 |
| D13 | Both root Key Vault feature flags false in both phases, verified against locked release and cleanup evidence | 6, 11, 16 |
| D14 | Root registration mode `none`, selected provider support and required namespace registrations verified | 6, 14A–B |
| D15 | Both interfaces match approved names, types, non-null constraints and validations with no defaults | 5, 7, 10, 14B |
| D16 | Owner workstation used only for authorized dummy GET, other execution confined to sandbox | 14A, 14D, 18 |
| D17 | Deleted Development vault and scheduled expiry recorded, any necessary early purge separately authorized and verified | 16, 18 |
| D18 | Authorized Management dummy deletion verified with retained soft-deleted record | 14D–E |
| D19 | Development negative plans produce expected variable diagnostics without saving or applying | 14B |

## 22. Jira acceptance criteria traceability

**Jira ALZ-18** is authoritative. ChatGPT supplied the five criteria below from the issue through the owner’s revision request. Codex has not independently retrieved Jira evidence. Reconcile the wording with ALZ-18 before implementation and refer differences to the owner. All results and acceptance remain pending.

| Criterion | Planned validation | Required sanitized evidence | Owner checkpoint |
|---|---|---|---|
| Terraform configuration reviewed, validated and approved | Review each diff, selected schema, formatting, validation, negative cases and phase plans (§14A–B) | Reviewed revision, lock version, command results, expected diagnostics and plan summaries | Stage 4 increment approval, plan review before each apply and Stage 5 results review |
| Key Vault deployed as approved and verified | Compare Azure settings, outputs, RBAC and ACLs with §12 in both phases, verify cleanup and repeat plan (§14C/E, §16) | Authorized apply results, settings comparison, Development cleanup record and Management plan exit 0 | Separate cost, protection, grant and deployment approvals per phase, cleanup acceptance before promotion and Stage 5 review |
| Authorized host dummy retrieval without value disclosure or Terraform state persistence | Run version-specific boolean GET, review Terraform data flows, outputs, state addresses and clean plans before and after deletion (§14D) | Boolean success, version match confirmation, exclusion review and deletion checks. Address lists alone cannot prove value absence. | Authorize write, host GET and deletion individually, review each phase’s results |
| Access controls, deployment procedures and validation results documented | Compare READMEs, reports and tutorial with verified steps and effective access (§19) | Reviewed documentation, sanitized results, limitations and approved report references for Jira | Stage 7 documentation approval and owner approval before report commits |
| Project owner review and acceptance completed | Reconcile criteria, outstanding issues, approvals, Git status and Jira evidence (§18–20) | Review record, accepted exceptions if any, final report and explicit acceptance record | Stage 6 implementation approval and Stage 8 final owner acceptance |

**Stage 3 handoff** — The project owner approved the plan. Subsequent work remains subject to the separate checkpoints in §18.

</details>
