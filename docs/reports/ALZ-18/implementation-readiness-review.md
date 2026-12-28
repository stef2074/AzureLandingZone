# ALZ-18 — Implementation readiness review

> **Management deployment succeeded.** See the [final reconciliation](key-vault-implementation.md#final-reconciliation--28-december-2026) and [latest evidence and acceptance](key-vault-implementation.md#documentation-corrections-and-verification). Earlier restart and deployment instructions are historical.

Workflow C · Stage 4 · 2026-12-27 · Awaiting project owner review

**Resume at the Increment 3 Resource Group checkpoint.** The [approved plan](implementation-plan.md) §13 puts the reusable vault next only after the group increment is accepted. The recorded group plan and this checkout differ. Resolve that difference and the D15 contract discrepancy before editing. No decision D01–D19 is changed by this review.

## Current baseline and prior evidence

Codex used the direct AzureLandingZone workspace in Docker Sandbox for a documentation-only reconciliation. Git 2.47.3 reported a clean working tree before this report on `feature/ALZ-18-deploy-centralized-key-vault` at `74cd757`, eight commits ahead of the local tracking reference. No remote synchronization was checked. An initial shell brace pattern failed to expand. Explicit file paths succeeded.

- **Increments 1–2.** The [Management root](../../../platform/management/README.md) contains the foundation, templates and tracked AzureRM 4.81.0 lock. Local backend, variable file and cache are present. Their contents and active pairing were not inspected. Preserve them and skip the plan's initial copy procedure. The [2C inventory](remote-state-readiness.md) was a point-in-time observation before subsequent host activity.
- **Increment 3.** The [implementation record](key-vault-implementation.md) reports successful empty-foundation checks and a local group addition with formatting and validation at the earlier baseline. The [KeePassXC tutorial](../../tutorials/terraform-keepassxc-authentication.md) records owner verification of initialization, validation, locking and a Development plan proposing only `rg-security-test` in `eastus2` (+1, change 0, destroy 0). No apply or migration occurred. The [index](README.md) still lists group plan review as pending. Neither record establishes acceptance or an identical tested revision here.
- **Current source.** Management `main.tf` and `outputs.tf` are empty. No module source exists in `modules/key-vault/`. The [project README](../../../README.md) and [architecture](../../architecture.md) agree on foundation-only scope. No group, vault, assignment or deployment can be inferred from prior plan counts.

## Decisions and discrepancies

| Decisions | Reconciliation |
|---|---|
| D01–D02, D11 | Retain one root for both phases. Increment 3 covers only `azurerm_resource_group.security` using the name and location inputs. Increment 4 passes both managed attributes to the reusable child, supplies the provider tenant and exports only ID, name and vault URI through both interfaces. |
| D03–D04, D06, D13–D14 | Root constraints remain Terraform >= 1.8.0 and AzureRM ~> 4.0. The unaliased provider targets `target_subscription_id`, disables automatic recovery and purge and sets registration to `none`. Preserve implicit child inheritance. The lock supersedes the plan's pre-init snapshot. Confirm applicable schema evidence and required namespace registrations before dependent use. |
| D05, D07–D09 | Keep default workspace and independent Management storage keys as paired below. Both phases require East US 2, Standard, RBAC, public endpoint, Deny, bypass None, verified unique public IPv4 /32 clients and no subnet rules. Verify actual client egress and endpoint reachability. |
| D10 | Increment 5 grants the verified owner Key Vault Secrets Officer only at vault scope. Development Contributor and Management container Storage Blob Data Contributor do not establish role assignment authority or permanent deployment rights. Resolve effective rights before those operations. No Terraform secret access or sandbox grant. |
| D15, D19 | The [foundation review](terraform-foundation-review.md) describes a validated contract. Commit `c2f3b6b` subsequently changed declarations and the example. The current 15 typed inputs have no defaults, explicit non-null restrictions or validation blocks. Six names differ from §5. The prescribed negative plans cannot establish the required diagnostics against this interface. |
| D12, D16–D18 | Preserve the phased proof, separate authorizations, restricted dummy GET and retention rules below. Earlier sandbox Terraform instructions conflict with current host policy. |

### Contract decision before implementation

| Approved §5 input | Current declaration and example |
|---|---|
| `sku_name` | `key_vault_service_tier` |
| `rbac_authorization_enabled` | `role_based_access_control_enabled` |
| `network_acls_default_action` | `network_access_control_default_action` |
| `network_acls_bypass` | `network_access_control_bypass` |
| `network_acls_ip_rules` | `network_access_control_ipv4_address_rules` |
| `network_acls_virtual_network_subnet_ids` | `network_access_control_virtual_network_subnet_ids` |

Request owner direction on reconciling the standardized foundation with D15. Recommend restoring the approved names, non-null settings and §5/§10 checks under explicit corrective scope, coordinating the example and private host inputs. Do not silently reverse the standardization or reinterpret D19. Once validations exist, only authorized Development negative plans count, unsaved and unapplied, with the expected per-variable errors and a final positive plan.

### Execution boundary

[AGENTS.md](../../../AGENTS.md), [project instructions](../../project-instructions.md), [engineering principles](../../engineering-principles.md), [sandbox guidance](../../docker-sandbox.md) and architecture under ALZ-21 place **every Terraform operation on the owner's host**, including formatting, initialization, authentication, backend checks, validation, planning, state operations and any authorized apply or destruction. Codex remains in the sandbox for approved development and static checks. Use host KeePassXC and KWallet only when authentication is needed. Keep credentials, session details, plans and state private.

The plan's D16 sandbox wording cannot govern Terraform under current policy. Preserve its separate dummy-secret boundary. The only workstation secret operation is an individually authorized version-specific GET returning a boolean. Confirm the approved operator and session for separate write and deletion before testing. Host Terraform policy conveys no secret-operation authority.

ALZ-16 is closed despite earlier open references in the plan, index and implementation record. MCP discovery proves limited reads only. The earlier CLI exception and Decision 016 plan evidence grant no further execution rights. README scheduling language predates this Stage 4 resumption. Live Jira status and §22 criteria were not independently verified. Confirm any outstanding criteria reconciliation with the owner.

## Owner checkpoints

1. **Now.** Review this report, resolve the contract discrepancy and identify the tested group source and approval status. If available, reconcile that source and its evidence with this branch. Otherwise authorize reintroducing only the §13 group after resolving the foundation scope. Reuse applicable evidence. Obtain separate owner approval for host checks needed for changed or unverified source and accept the group plan before vault integration. An isolated apply is optional and separately gated.
2. **Before dependent host work.** Verify the applicable tools, approved session, tenant, effective target, private input pair, backend identity, default workspace, cache, overrides, competing sessions, state ownership, history and leases per §14A. Keep locking enabled. Stop on ambiguous ownership or unexpected changes. Authorize downloads, initialization and planning as applicable. Check group ownership, global and deleted vault names, permissions, policy and network access at the relevant increment.
3. **Before deployment.** Review each increment and phase plan, costs, budget and protection settings. Authorize deployment and permission grants separately. If all additions remain pending, expect only group, vault and owner assignment. Verify effective settings, access, outputs and clean follow-up plans. Keep secrets outside Terraform. Separately approve dummy write, GET and deletion, verify exclusion and deleted records without exposing values.
4. **Before promotion.** Accept Development validation, review the exact destroy plan and separately authorize destruction and permission removal. Verify empty managed state, removal, scheduled seven-day vault expiry and name reservation. Early Development purge or recovery needs separate approval. Accept cleanup before switching both local files and authorizing host reconfiguration without migration. Preserve both histories. Repeat applicable gates for Management, verify a clean plan and retain its deleted dummy for 90 days. Never apply temporary teardown to Management.

| Phase | Management backend key | Group / vault | Retention / purge protection |
|---|---|---|---|
| Development | `platform-management-development.tfstate` | `rg-security-test` / `kv-alz-test` | 7 days / off |
| Management | `platform-management.tfstate` | `rg-security` / `kv-alz-management` | 90 days / on |

Only this report was created. The required index entry is deferred because existing files are explicitly out of scope. Include it in a separately authorized index update before report commit. No repeated tests or Stage 2 analysis, Terraform execution, Azure operations or Git mutations. Stage 4 remains paused for owner review.
