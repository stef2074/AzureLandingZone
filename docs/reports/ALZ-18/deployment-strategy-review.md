# ALZ-18 deployment strategy review

> **Management deployment succeeded.** See the [final reconciliation](key-vault-implementation.md#final-reconciliation--28-december-2026) and [latest evidence and acceptance](key-vault-implementation.md#documentation-corrections-and-verification). Earlier restart and deployment instructions are historical.

> Historical review. The [implementation record](key-vault-implementation.md) supersedes the name and deployment status below. Follow the [current plan](implementation-plan.md) for the remaining resources.

**Deploy once to Management.** [ALZ-18](https://sjs-org.atlassian.net/browse/ALZ-18) (In Progress, updated 28 December) confirms no temporary vault was deployed. Retire the Development rehearsal, destruction, purge, expiry and promotion gates. There is no infrastructure cleanup or state migration to perform. Strategy approval grants no execution authority.

## Review basis

Workflow A covers this requirements and evidence review. Resume Workflow C at the affected increment only after review. Read-only inspection in the project sandbox used Git 2.47.3 on branch `feature/ALZ-18-deploy-centralized-key-vault` at `742b5b0` plus working changes. The direct Jira request returned 403. The read-only Atlassian connector supplied the issue and six criteria. Separate comment retrieval was unavailable. Prior decisions below follow the [approved plan](implementation-plan.md) §§7–12 and its reference to approval 10252.

Apply [AGENTS.md](../../../AGENTS.md), [project instructions](../../project-instructions.md), [engineering principles](../../engineering-principles.md) and [sandbox guidance](../../docker-sandbox.md). All Terraform operations belong on the owner's host. ALZ-18 reuses ALZ-17 preparation and is independent of local authentication. Keep KeePassXC/KWallet integration and ALZ-16 workflow work outside this change.

## Confirmed permanent design

| Area | Required outcome |
| --- | --- |
| Placement | Management, new dedicated `rg-security`, East US 2 (`eastus2`), Standard `kv-alz-management`. Verify global availability and live and deleted inventory. Stop on conflicts. |
| State | Management Azure Storage, container `tfstate`, key `platform-management.tfstate`, default workspace. Preserve all other roots and historical keys. |
| Firewall | Public network access enabled, default `Deny`, bypass `None`, only verified owner-approved public IPv4 /32 rules, no subnet IDs. Confirm actual client egress privately. No private endpoint or network build. |
| Protection | Soft delete enabled for 90 days and purge protection enabled from creation. Retention is fixed at creation and purge protection cannot be disabled. Keep provider automatic recovery and purge on destroy false. |
| Access | Azure RBAC. One Key Vault Secrets Officer assignment to the verified project owner at this vault only. No access policies, Terraform secret grant or sandbox grant. |

## Minimum amendments after approval

1. **[Architecture](../../architecture.md) and [project README](../../../README.md).** Update centralized security, current status and state inventory to one active Management target and key. Distinguish locally implemented resources from deployment. Remove stale deferral and foundation-only wording. Preserve Decision 016, prior validation and unrelated Development workloads.
2. **[Implementation plan](implementation-plan.md).** Preserve the approved baseline with a dated supersession. Amend §§1, 5–6, 10–22 where phase-dependent. Apply D01, D05–09, D12–14 to Management alone. Replace §14E promotion with first-use preparation before §14B. Retire §16 temporary teardown and D17, retain failure safeguards and D18. Align D16 with current host-only policy. Record the later Increment 4 input decision against D15 and retire obsolete D19 Development diagnostics. Preserve every unaffected decision and separate approval gate. Replace §22 with the six checks below.
3. **Deployment guidance.** Revise [Management README](../../../platform/management/README.md) prerequisites, examples, state checks and runbook and remove phase instructions from the [module README](../../../modules/key-vault/README.md). At documentation review, index this review, append current status to the implementation record and base the deployment tutorial on verified Management results. Preserve the [authentication tutorial](../../tutorials/terraform-keepassxc-authentication.md) as scoped historical evidence.
4. **Configuration under `platform/management/`.** Update `backend.tf.example` key and comment and `terraform.tfvars.example` target placeholder, group, vault, retention and purge flag. Retain private placeholders and existing ACL and role fields. Narrow the target description in `variables.tf`. The ignored local pair still selects the Development key and test resources. After authorization, reconcile the host's private `backend.tf` and `terraform.tfvars` together with the permanent settings. Never overwrite blindly or reuse a Development plan.
5. **Outstanding original work.** After Increment 4 acceptance add only `azurerm_role_assignment.owner_secrets_officer` in root `main.tf` using `module.key_vault.id`, `var.owner_principal_id` and `var.owner_role_definition_name`. Preserve existing group, tenant lookup, untracked reusable child, three outputs, standardized typed inputs, configurable target, inherited provider, disabled registration and AzureRM 4.81.0 lock. No new root, dependency, environment switch or validation refactor.

## Evidence retained and limits

- [Implementation record](key-vault-implementation.md) and host tutorial establish earlier initialization, locking and release, default workspace, validation, empty foundation plan and accepted Increment 3 Development group plan (+1, zero changes or destroys). Preserve those milestones and the tested authentication procedure. No apply or migration occurred. Earlier [state inventory](remote-state-readiness.md) is time- and key-specific.
- [Consistency review](terraform-consistency-review.md) and working Increment 4 establish static input forwarding, module mapping and output checks for the reviewed files. Preserve the modified root and reports and untracked module and [readiness review](implementation-readiness-review.md). The later implementation entry supersedes earlier pending group status and proposed restoration of old names and validation blocks. Current declarations cannot produce the old D19 diagnostics. Check actual inputs and planned values explicitly.
- Increment 4 host validation remains pending in the available record. No earlier plan, role listing, backend check or MCP discovery proves Management readiness. Repeat target-dependent checks on the exact candidate revision without rebuilding accepted increments.

## Outstanding authority and acceptance evidence

**Permission gap.** Documented Development Contributor and Management container Storage Blob Data Contributor do not establish Management resource provisioning or role assignment rights. Verify effective tenant, deployment principal and distinct owner object ID. Confirm Management subscription authority to create the group and appropriate group and vault read/write/delete rights, deleted-vault discovery, role definition read and Microsoft.Authorization/roleAssignments read/write/delete at the intended scope. Contributor alone cannot grant roles. Check inherited and duplicate grants, conditions, deny assignments, policy, activation and required provider registrations. Verify backend Entra list/read/write and lease rights separately. Obtain separate approval for any missing privileges or grant. No permission change is proposed automatically.

| Updated Jira criterion | Evidence still required |
| --- | --- |
| 1. Configuration | Owner verifies private pair, overrides, cached backend, state ownership, versions, leases and exclusive access before use. Initialize cleanly or authorize reconfiguration without migration. Check default workspace, lock, schema, formatting of both paths and root validation. From confirmed empty state expect group and vault only (+2) before assignment. Review and approve each increment. |
| 2. Permanent deployment | Refresh checks and review private final plan (+3 including assignment, no changes or destroys from empty state), cost, budget and irreversible settings. Stop on unexpected state or actions. Obtain plan approval, separate grant authorization and separate deployment authorization. Verify actual resources, protection, outputs and clean follow-up plan. |
| 3. Effective access | Verify principal, built-in role and exact vault scope after propagation. Compare effective ACLs and test authorized host connectivity and data-plane access without widening rules. |
| 4. Dummy secret | Separately authorize non-sensitive Management write and version-specific host retrieval outside Terraform. Record boolean success only. Verify exclusion from configuration, plans, state, Git, logs and reports. Separately authorize deletion, verify retained 90-day deleted record and clean plan. No purge or vault teardown. |
| 5. Documentation | Record sanitized settings, access, procedures, results, limitations and approvals. Exclude identifiers, IP addresses and secret values. |
| 6. Acceptance | Obtain implementation, validation, documentation and final owner review and acceptance. Preserve historical records. |

Only this proposal was written. No Terraform, Azure operations, Git mutations or changes to existing files. Await owner approval before amendments or execution.

## Amendment results

28 December 2026 · Workflow C, Stage 4 · Awaiting owner review

The [updated Jira issue](https://sjs-org.atlassian.net/browse/ALZ-18) and owner decisions supersede the original proposal in two respects.

- The approved name is **`kv-security`** in new `rg-security`. Jira records an Azure CLI global availability check on 28 December 2026. Recheck before deployment. This review performed no live check.
- **Increment 4 passed host initialization, validation and planning and received owner approval.** Preserve this non-deploying evidence alongside the foundation and group results. Fresh Management validation remains required.

### Changes

- `README.md` and `docs/architecture.md` describe direct Management deployment, implemented resources, pending assignment and independent state.
- `docs/reports/ALZ-18/` contains the updated `implementation-plan.md` with a current six-criterion procedure and archived original baseline, corrected `key-vault-implementation.md`, updated `README.md` index and this `deployment-strategy-review.md`.
- `platform/management/README.md` and `modules/key-vault/README.md` document permanent protections and deployment checks. In the Management root, `backend.tf.example` selects `platform-management.tfstate`, `terraform.tfvars.example` selects Management and the permanent settings, and `variables.tf` changes only the target description.

### Verification and remaining gates

In the project sandbox at `742b5b0` plus working changes, Git 2.47.3 whitespace checks passed. Python 3.14.11 static checks confirmed the original plan body remains intact, local link targets in the reviewed guidance exist, all reports are indexed, all 15 example input names match the root declarations, the state key matches and the root still contains no grant. Example review confirmed 90 days, enabled purge protection, RBAC, Standard tier and unchanged restricted public access. No additional deviations.

No Terraform, Azure changes, private configuration edits or Git mutations. Preserve pre-existing changes. Await owner review. Increment 5 requires separate approval. Before deployment verify the private Management pair, backend ownership, locking, provisioning and assignment authority, name availability, network and current host validation. Review costs and final plan, obtain separate grant and deployment authorization, then verify access and dummy operations under their own approvals. Complete documentation and owner acceptance from verified results.
