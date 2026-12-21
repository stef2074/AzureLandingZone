# ALZ-17 repository analysis

**Workflow C, stage 2 · Analysis dated 2026-12-21 · Owner approved**

## Scope and conclusion

The owner approved documentation analysis in `alz-17` and supplied the ALZ-17 scope after the initial preflight. Both initial questions are resolved for this review. The current documentation omits the verified local KeePassXC workflow and describes sandbox execution as the general requirement. Document the owner-operated local path explicitly while retaining the sandbox requirement for agents. See the proposed [implementation plan](implementation-plan.md).

## Sandbox observations

| Check | Verified result |
| --- | --- |
| Sandbox | `alz-17` |
| Working directory | `/home/stef/Code/AzureLandingZone-ALZ-17` |
| Execution context | Linux x86_64, user `agent`, UID 1000 |
| CLI versions | Codex 0.179.0 and Git 2.47.3 |
| [AGENTS.md](../../../AGENTS.md) | Read in full, 3,858 lines |
| Repository structure | Root listing included `applications/`, `bootstrap/`, `docs/`, `landing-zones/`, `management-groups/` and `platform/` |

Read access was verified for the [project README](../../../README.md), [architecture](../../architecture.md), [engineering principles](../../engineering-principles.md), [Docker Sandbox documentation](../../docker-sandbox.md), [project instructions](../../project-instructions.md) and all ten Markdown files under [ALZ-18 reports](../ALZ-18/README.md).

The project README and top-level Markdown documents under `docs/` contained no literal `ALZ-17` reference. Only the ALZ-18 directory existed under `docs/reports/` before this report was saved. Documentation access checks did not establish the current Terraform authentication behavior.

## Owner-provided Git evidence

The owner verified branch `docs/ALZ-17-document-terraform-authentication`, baseline `aa30caa` and a clean working tree on the host before report creation. The sandbox contained a `.git` file. The owner intentionally excluded the parent Git metadata from the mount.

Local Git verification was therefore omitted. This limits independent verification of branch, history and working-tree state while allowing file-based inspection. No Git repair or mount expansion was attempted.

## Authentication evidence

| Context | Evidence and limits |
| --- | --- |
| ALZ-17 local workstation | The owner identifies the verified local implementation as a Python launcher with YAML configuration, Konsole integration, a dedicated KeePassXC Automation database, KWallet unlock and optional interactive authentication. Terraform runs in an isolated authentication environment with a dedicated Microsoft Entra service principal. The owner reports successful validation and a non-deploying plan. No launcher, YAML, desktop profile or local execution transcript was found in this checkout. Exact root, versions, plan counts, environment settings and separate tests of each unlock mode are unconfirmed. |
| Provider | Approved Contributor scope is the Development subscription. It permits resource changes, so a non-deploying plan is an operational boundary. It supplies no general Management or Connectivity rights and does not grant role assignment authority. |
| Remote state | Approved Storage Blob Data Contributor scope is the Management storage account's `tfstate` container. This covers blobs across independent state keys and permits writes and deletion. It is neither a single-key restriction nor Management subscription Contributor. Preserve the backend, keys, locking and state history. Effective role assignments were not queried. |
| ALZ-16 sandbox | The ALZ-18 [credential review](../ALZ-18/credential-injection-review.md) records successful ARM reads using host proxy substitution in `alz`. The later [remote state review](../ALZ-18/remote-state-readiness.md) records a scoped Storage REST listing and an absent temporary blob on 2026-12-19. Neither establishes Terraform credential acquisition, backend locking, current state ownership or general sandbox readiness. ALZ-16 remains pending. |
| ALZ-18 workstation | The [implementation record](../ALZ-18/key-vault-implementation.md) covers an owner-only Azure CLI exception for the empty Key Vault foundation. Its no-change plan, locking result and CLI backend flags belong to that test. They cannot establish ALZ-17 details or authorize host fallback. |
| GitHub Actions | [JobAssistant identity configuration](../../../applications/jobassistant/github-oidc/main.tf) defines separate federated trust using immutable IDs and Website Contributor at resource group scope. Preserve that identity, subject, role and state. No CI credential replacement or runtime OIDC test is implied. |

## Current documentation review

| Source | Finding and proposed disposition |
| --- | --- |
| [README](../../../README.md), Current Status, Technologies and Development Workflow | ALZ-17 is absent. Identify the local tools and validation outcome, qualify pending authentication as sandbox-specific and link to the architecture. Keep ALZ-16 and ALZ-18 statuses separate. |
| [Architecture](../../architecture.md), Development Environment, Current Design Decisions and Terraform Authentication | The narrative stops at initial Azure CLI use and the strategy omits local Terraform. Add the local trust boundary, provider and backend scopes, and evidence limits. Keep centralized Key Vault, supported proxy clients, MCP discovery, managed identity and GitHub OIDC distinct. |
| [Engineering principles](../../engineering-principles.md), Secret Management, Development Environment and Validation | Explain how local credential storage coexists with centralized Key Vault and passwordless CI. Bound local execution by operator and purpose. Keep deployment authorization separate. The documentation list still calls the existing sandbox guide planned. |
| [Sandbox guide](../../docker-sandbox.md), Authentication and Terraform Remote State Access | Add a short cross-reference and the later scoped REST observation. Retain pending readiness checks, independent provider and backend verification, and no automatic host fallback. Do not copy local secrets or workstation unlock procedures into sandbox setup. |
| [Agent instructions](../../../AGENTS.md) and [project instructions](../../project-instructions.md) | The environment rules reserve development execution for `alz`. The agent security configuration also describes credential persistence as pending. Clarify the owner-local boundary separately with explicit instruction approval. This review grants no change to agent permissions. |

## Deployment documentation and permission boundaries

Reviewed all eight deployment READMEs against their provider declarations and backend examples. Six prescribe `az login`, monitoring assumes an authenticated CLI and Management requires external authentication. Preserve legitimate alternative identities. A blanket replacement would imply permissions outside ALZ-17.

| Root README | Constraint on local guidance |
| --- | --- |
| [Bootstrap](../../../bootstrap/README.md) | Creates Management backend resources and describes initial migration. Exclude bootstrap and migration from local authentication validation. |
| [Management groups](../../../management-groups/README.md) | Hierarchy and subscription placement require governance permissions beyond Development. |
| [Connectivity](../../../platform/connectivity/README.md) | Targets Connectivity. Development Contributor does not cover it. |
| [Monitoring](../../../platform/monitoring/README.md) | Uses three subscription providers. Preserve separate authorization checks. |
| [Development landing zone](../../../landing-zones/development/README.md) | Peering also uses Connectivity. The root name alone cannot establish eligibility. |
| [JobAssistant Development](../../../applications/jobassistant/development/README.md) | Reads a Management Log Analytics workspace. Blob access does not grant that read. |
| [JobAssistant OIDC](../../../applications/jobassistant/github-oidc/README.md) | Provisioning uses Entra and Azure role assignments. Distinguish operator login from the resulting federated job identity. |
| [Platform Management](../../../platform/management/README.md) | Temporary Development and permanent Management use distinct keys. The [provider](../../../platform/management/providers.tf) explicitly selects the target and the [backend example](../../../platform/management/backend.tf.example) selects Management. Do not infer which root was tested or extend the local role to vault RBAC or permanent deployment. |

All eight examples use `tfstate`. Only Connectivity, the Development landing zone and Platform Management explicitly set backend subscription IDs. None specifies `use_azuread_auth`. Verify how the launcher selects Entra data-plane authentication before publishing settings. Do not assume storage account key lookup, infer target subscription from a desktop session or change backend templates. The ignore rules cover local backend and variable files but provide no general YAML exclusion. Keep private configuration outside the checkout.

## Historical records and unrelated discrepancies

Reviewed the [ALZ-18 index](../ALZ-18/README.md) and its nine reports. The analysis, plan, foundation, injection, local configuration, documentation, indexing, state and implementation records contain historical ALZ-17 branch names, paths or references. The documentation review includes old links in a quoted diff. Preserve these records verbatim and use the current ALZ-18 index for navigation.

The ALZ-18 implementation record describes a Resource Group increment, while this checkout has an empty Management main.tf matching its foundation README. The architecture state list omits the temporary Development key. The project tree also depicts modules, scripts and shared directories absent here. Refer these discrepancies to the owner for separate reconciliation. They prevent inferring current deployment status but do not block documentation planning.

## Review evidence and limits

Read-only checks included pwd, sandbox name, id, uname, CLI version checks for Git and Codex, ls, find, wc, cat, grep, sed and a Python inventory of all 25 pre-plan Markdown files with terminology and relative-path checks. An initial shell brace expression failed during document lookup. Explicit paths succeeded. No Git metadata repair, external access, Terraform or Azure execution, state inspection or credential retrieval occurred. At analysis time, only two reports were authorized. The owner subsequently authorized the index in Increment 1.
