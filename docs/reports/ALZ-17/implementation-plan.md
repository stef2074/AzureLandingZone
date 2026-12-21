# ALZ-17 implementation plan

**Workflow C, stage 3 · Plan dated 2026-12-21 · Revised plan approved after Increment 1 began**

The owner accepted the [repository analysis](repository-analysis.md) and approved the expanded documentation scope. The evidence below resolves the earlier questions about the tested root, identity, unlock modes and plan outcome. ALZ-17 documentation is in progress. Only Increment 1 is authorized. Document the final Python solution only. Retain applicable shell commands for configuration and validation.

## Objective and execution boundary

Document the verified local Terraform authentication workflow and its limits. The exception covers the owner's SS-Ultra session for the specified Development configuration through initialization, validation and a non-deploying plan. It grants no standing permission for future runs, other operators, other roots, permanent Management deployment, apply, migration or general host fallback.

Codex remains in the authorized documentation sandbox `alz-17`. The standard `alz` development environment remains subject to ALZ-16. Prior sandbox ARM and scoped Blob REST observations do not establish Terraform provider or backend authentication. Keep the ALZ-18 host exception separate and preserve every ALZ-18 report.

No Terraform or Azure commands, credential or role changes, software installation, launcher edits, infrastructure changes, Git writes or workspace mount changes are part of this plan. The owner retains Git control. Use the owner-confirmed baseline `aa30caa` on `docs/ALZ-17-document-terraform-authentication` and preserve existing changes. Parent Git metadata is intentionally unavailable.

## Owner-verified evidence for documentation

These results come from the owner. Codex has not repeated the workstation tests.

| Component | Verified configuration |
| --- | --- |
| Workstation | SS-Ultra running Fedora Linux and KDE Plasma, with Konsole integration |
| Local identity | Dedicated Microsoft Entra service principal `sp-alz-terraform` |
| Resource access | Contributor assigned at Development subscription scope |
| State access | Storage Blob Data Contributor assigned at the Management `tfstate` container scope. This covers multiple keys and permits blob changes. It grants no general Management subscription Contributor access. |
| Credential lifecycle | Client secret **name** `terraform-local-auth`. Expiration 2027-06-18 21:22:40 UTC. Rotation planned for 2027-05-19. No rotation result is claimed. |
| Dedicated database | `Automation.kdbx`, KDBX 4, AES-256, Argon2d with 10 rounds, 64 MiB memory and 4 threads |
| Local permissions | KeePassXC directory `700`, database file `600` |
| Unlock | Existing KDE Secret Service provider retained. `secret-tool` retrieves the database password from KWallet. Interactive database unlock is an explicitly configured alternative. A KWallet failure must not be described as triggering an automatic prompt. |
| Final launcher | Python uses YAML configuration without interactive menus and retrieves service principal credentials via `keepassxc-cli` without displaying secret values. Only the launched shell and inherited child processes receive Terraform credentials. |

Document the following environment contract without publishing credential values.

| Variables | Meaning |
| --- | --- |
| `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_TENANT_ID`, `ARM_SUBSCRIPTION_ID` | Session-specific identity and subscription inputs. Keep values private. |
| `ARM_USE_AZUREAD=true` | Entra authorization for Azure Storage backend access |
| `ARM_USE_CLI=false`, `ARM_USE_MSI=false`, `ARM_USE_OIDC=false` | Disable these authentication paths in the local session only. Preserve legitimate Azure CLI use elsewhere and JobAssistant GitHub Actions OIDC. |

### Verified deployment and validation

The owner tested `platform/management` with AzureRM `4.81.0`, targeting Development. The backend remained in Management at storage account `stlandingzonetfstate001`, container `tfstate`, key `platform-management-development.tfstate`. Keep the permanent `platform-management.tfstate` key separate. Use placeholders in reusable examples.

| Check | Owner result |
| --- | --- |
| Python and KWallet authentication | PASS |
| Terraform initialization | PASS |
| Terraform validation | PASS |
| Remote state lock acquisition and release | PASS |
| `terraform plan -input=false` | PASS. 1 to add, 0 to change, 0 to destroy. Proposed resource group `rg-security-test` in `eastus2`. |
| Credential isolation after session exit | PASS |

No apply or state migration occurred. The proposed group was not deployed by this plan. The [current root README](../../../platform/management/README.md) describes an empty foundation, consistent with the inspected empty `main.tf`. Attribute the one-add result to the owner-tested configuration. Do not promise reproduction from this checkout or infer the tested revision. Preserve the separate historical ALZ-18 foundation result.

## Implementation sequence after approval

Validate each increment and submit it for owner review before starting the next. Use owner-managed logical commits. Maintain the index as reports are added or approved.

### 1. Establish the report index, update six core documents and record validation

Create `docs/reports/ALZ-17/README.md` linking to [Jira ALZ-17](https://sjs-org.atlassian.net/browse/ALZ-17) and the analysis, plan and Increment 1 validation report in reading order. Record purpose, stage, increment, status, dependencies and supersession. Add links to later reports when they exist.

| Document | Planned change |
| --- | --- |
| [README.md](../../../README.md) | Describe verified local use, relevant tools and validation limits. Distinguish pending ALZ-16 readiness. Add tutorial navigation when the file exists. |
| [docs/architecture.md](../../architecture.md) | Add Decision 016 after Decision 015 using the existing format. Record context, local identity, trust boundaries, role scopes, rationale, alternatives and risks. Align Development Environment, Terraform Authentication and the strategy summary. Preserve central Key Vault, managed identity, independent states and federated CI. |
| [docs/engineering-principles.md](../../engineering-principles.md) | Define local credential handling, lifecycle, least privilege, child-process exposure and host limits. Establish `docs/tutorials/` as the standard tutorial directory. |
| [docs/docker-sandbox.md](../../docker-sandbox.md) | Distinguish owner-local evidence from proxy-assisted REST checks and pending sandbox Terraform, backend and MCP readiness. Keep workstation credentials outside the sandbox. |
| [AGENTS.md](../../../AGENTS.md) | Update tutorial directory, environment, security and validation guidance consistently. Preserve owner-only authorization, agent isolation and deployment gates. Do not generalize the exception or invent further tutorial conventions. |
| [docs/project-instructions.md](../../project-instructions.md) | Align planning-agent guidance, tutorial location, evidence attribution and execution limits with AGENTS.md. Identify approved documents for later owner-controlled synchronization. |

Create `docs/reports/ALZ-17/validation-report.md` for Increment 1. Check the 8,000-character project instruction limit, project-specific instruction boundaries, formatting, links, security and file scope. Verify that Decision 016 is unique, the six documents agree on execution authority and no instruction grants new access.

### 2. Create the tutorial and connect applicable deployment guidance

Create `docs/tutorials/terraform-keepassxc-authentication.md`. Cover purpose, prerequisites, identity and RBAC, database hardening, password retrieval, YAML and Konsole integration, shell isolation, safe verification, troubleshooting, rotation and lessons learned. Explain the risk of privileged child processes and shared state access. Keep secrets out of configuration examples, command arguments, terminal profiles, history, logs, plans and reports. Mark **Synology backup and recovery verification deferred**. Do not claim recoverability.

Obtain missing operational details from ChatGPT before documenting exact commands, YAML fields, unlock selection, entry mapping, Konsole setup or failure handling. Use an owner-relayed handoff if necessary. Confirm the final Python entry point, distinguish database unlock from Azure authentication and use safe placeholders. Do not invent instructions or request credentials.

Update [Platform Management](../../../platform/management/README.md) with the tested temporary Development pairing, tutorial link, plan-only scope and permanent Management exclusion. Preserve ALZ-18 prerequisites and separate approval gates. Add tutorial links from the project README and relevant core sections.

Review the remaining seven READMEs for statements that imply Azure CLI is universally required. Where applicable, qualify the procedure as specific to that deployment and cross-reference the authentication strategy. Preserve working CLI steps. Keep bootstrap and management-group authority, Connectivity, multi-subscription monitoring, Development peering, JobAssistant Management reads and OIDC provisioning requirements explicit. Do not advertise local coverage for these roots. Record the disposition of each README in validation.

### 3. Validate documentation and prepare final records

Extend the Increment 1 validation report. Map each approved requirement to evidence, status and remaining limitations. Separate the owner's workstation PASS results from Codex documentation checks. Record actual checks, outcomes and any failures. Include the unverified tested revision and deferred Synology work. Do not report sandbox readiness, live OIDC testing or independent cloud verification.

Check relative paths and anchors, Markdown tables, whitespace, terminology, decision numbering, tutorial links, report ordering and sensitive-data exposure. Compare provider and backend references against the repository examples and lock file. Verify unchanged Terraform, state configuration, OIDC definitions and ALZ-18 history through the scoped file review and owner-provided Git differences. Documentation checks cannot establish live infrastructure state.

After owner review of validation, create `docs/reports/ALZ-17/implementation-report.md` covering delivered changes, acceptance criteria, validation, documentation, deviations, residual risks, lessons, repository status and pending actions. Update the index with both reports and verify all links again. Present the final records for acceptance. Record only confirmed Git, Jira and approval outcomes.

**Current checkpoint** — Increment 1 began prematurely, before explicit approval of the revised plan. The owner subsequently approved the analysis and revised plan and retained the existing work. Increment 1 passed review with minor corrections. The corrections await review before Increment 2. Final documentation acceptance remains pending.
