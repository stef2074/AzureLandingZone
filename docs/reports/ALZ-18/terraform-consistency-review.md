# ALZ-18 Terraform consistency review

27 December 2026 · Workflow A · Awaiting owner review

**Monitoring is the only root without declared version constraints.** Its committed lock file selects a different AzureRM major version. Decide that root's compatibility policy separately before considering any alignment. The current ALZ-18 module call and outputs match the child interface by inspection. No evidence here establishes deployment readiness.

## Scope and evidence

Static repository research in sandbox `alz`, branch `feature/ALZ-18-deploy-centralized-key-vault`, HEAD `74cd757` plus working changes. Included the modified Management main and outputs files and untracked Key Vault module. Sources include AGENTS.md, [project instructions](../../project-instructions.md), [engineering principles](../../engineering-principles.md), [architecture](../../architecture.md), root and module READMEs, the [plan](implementation-plan.md) and [increment 4](key-vault-implementation.md#increment-4--reusable-vault-and-management-integration--2026-12-27-utc).

Git 2.47.3 read-only status, diff statistics and file listings plus filesystem inspection and Python 3.14.11 text comparisons covered 44 source files, eight backend examples, eight variable examples and eight provider locks. Each of the eight roots has main, variables, outputs, providers and versions files. The child has all except providers. Local backend and variable files were compared structurally by key only. Their key sequences match their respective examples. State, caches and private values were outside the review. No Terraform, cloud access, formatting or semantic validation. References below are repository-relative. Only this report was added. The report index remains unchanged under the existing-file restriction.

## Decisions with operational implications

| Topic | Repository evidence | Owner decision |
|---|---|---|
| Provider compatibility | Empty `platform/monitoring/versions.tf`, AzureRM 5.0.1 in `platform/monitoring/.terraform.lock.hcl:4–5`. All seven other roots and the child specify Terraform `>= 1.8.0` and `hashicorp/azurerm ~> 4.0`, e.g. `bootstrap/versions.tf:1–9` and `modules/key-vault/versions.tf:1–9`. OIDC also requires `hashicorp/azuread ~> 3.0` in `applications/jobassistant/github-oidc/versions.tf:4–13`. | Confirm whether Monitoring should retain 5.x with explicit bounds, remain unconstrained or target 4.x after compatibility review. Copying the common range would exclude its locked selection. Other roots select 4.80.0 or 4.81.0 within range. OIDC selects AzureAD 3.9.0. Lock selections alone do not establish runtime compatibility. |
| Backend subscription | `platform/management/backend.tf.example:2–5`, Connectivity and Development landing zone explicitly supply subscription_id. Bootstrap, Management Groups, Monitoring and both application examples omit it, e.g. `applications/jobassistant/development/backend.tf.example:2–6`. All use AzureRM with the same four storage and key fields. | Decide whether to document root-specific subscription selection or make Management explicit across examples. Omission alone does not establish the effective backend subscription. Preserve independent states. |
| Fixed names and defaults | `management-groups/main.tf:3–35` fixes hierarchy names. `applications/jobassistant/development/main.tf:40–43` fixes a diagnostic name while `platform/monitoring/main.tf:30–55` takes names from inputs. `applications/jobassistant/github-oidc/main.tf:9–15` fixes development wording but parameterizes the subject environment. Only `bootstrap/variables.tf:6–27` defaults location and two names. Its example omits both defaulted names. | Confirm which values are stable design choices and which vary by environment under Configuration Management. A different GitHub environment could leave a misleading label. Changing names or removing defaults could affect resources or callers. |

## ALZ-18 and interface conventions

- **Ownership and identifiers.** AGENTS.md calls for role-based resource identifiers. Bootstrap reuses `backend` across three types (`bootstrap/main.tf:1–20`), Connectivity distinguishes `hub`, `gateway` and `shared_services` (`platform/connectivity/main.tf:6–55`), and JobAssistant reuses the workload label (`applications/jobassistant/development/main.tf:1–18`). Management uses `security`, `current` and `key_vault` for the group, client data and call (`platform/management/main.tf:1–13`). The child uses `central` (`modules/key-vault/main.tf:1`), explicitly planned at `implementation-plan.md:132`. This is the sole child example. Keep the approved address unless the owner separately chooses a different reusable-module convention. Renames can change state addresses.
- **Subscription selection.** Dedicated roots use named string IDs, e.g. `bootstrap/providers.tf:4` and `platform/connectivity/providers.tf:4`. Monitoring adds named aliases (`platform/monitoring/providers.tf:1–20`). Management's `target_subscription_id` follows the documented multi-target rule for Development and Management (`platform/management/variables.tf:3–6`, `providers.tf:10`). OIDC separately configures Entra tenant and AzureRM subscription (`applications/jobassistant/github-oidc/providers.tf:1–9`). These differences follow deployment responsibilities.
- **Inputs and references.** All 13 required child inputs in `modules/key-vault/variables.tf:1–64` have arguments in `platform/management/main.tf:8–26`. Group name and location reference the managed group, tenant ID comes from client data, and ten settings retain root names and types. The child inherits AzureRM. Root recovery and purge controls stay in `platform/management/providers.tf:1–12`. Direct references also connect storage resources in `bootstrap/main.tf:6–20`. External hub discovery uses a data source in `landing-zones/development/main.tf:1–5`.
- **Pending work.** The only declared variables without a corresponding var reference found across these directories are `owner_principal_id` and `owner_role_definition_name` (`platform/management/variables.tf:68–76`). Both remain required. The current root does not grant that role. The planned root assignment consumes the vault ID (`implementation-plan.md:112–113,133`). Retain this distinction when reviewing increment 4.
- **Types and vocabulary.** Names and IDs use strings, flags use bool, day counts use number, and firewall collections use list(string) (`platform/management/variables.tf:23–65`). Connectivity wraps one string prefix in a list (`platform/connectivity/variables.tf:33–36`, `main.tf:21–23`). This represents different cardinality. Example literal forms match declared types by text inspection. The child translates `key_vault_service_tier` and `role_based_access_control_enabled` to `sku_name` and `rbac_authorization_enabled` (`modules/key-vault/main.tf:7–8`). Compare `app_service_plan_sku_name` and `log_analytics_workspace_sku` in the respective development application and Monitoring variables files at lines 36 and 31. Decide whether future interfaces should favor service terminology or provider spelling. Existing names are caller contracts.
- **Outputs.** Child `id`, `name`, `vault_uri` map to root `key_vault_id`, `key_vault_name`, `key_vault_uri` with matching descriptions and order (both `outputs.tf:1–14`). This matches the plan at lines 139–141. Bootstrap exposes three names and Management Groups five qualified IDs (`bootstrap/outputs.tf:1–14`, `management-groups/outputs.tf:1–24`). All populated blocks put description before value. The repeated word in `management_management_group_id` follows the same pattern as `connectivity_management_group_id`. Decide whether to clarify the prose “Management Management Group” in `management-groups/variables.tf:7` and `outputs.tf:7` while preserving the exported key.

## Presentation decisions

| Area | Observed patterns and references | Owner choice |
|---|---|---|
| Capitalization and descriptions | The same monitoring group is described as “Resource Group” in `applications/jobassistant/development/variables.tf:17` and “resource group” in `platform/monitoring/variables.tf:17`. Management and the child also use lowercase at lines 9 and 2. Monitoring uses “subscription id”, “log analytics workspace”, “Pricing sku” and “activity log diagnostic setting” at lines 2–12, 27–37 and 42–52. Compare “ID”, “SKU” and “Log Analytics Workspace” in `applications/jobassistant/development/variables.tf:2,37,57`. | Engineering Principles gives “Resource Group”, “ID” and “Activity Log Diagnostic Setting” examples and distinguishes official names from generic terms. Confirm how to classify generic mentions and whether to align Monitoring with those examples and uppercase acronyms. |
| Wording and units | `bootstrap/variables.tf:7` uses “will be deployed” versus “are deployed” in `platform/management/variables.tf:14`. Monitoring retention at line 37 omits days in prose while Management line 34 states the unit. | Decide whether to prefer present tense and explicit units for comparable descriptions. |
| Grouping and order | Variables consistently put description before type and optional default last. Management, Connectivity and Monitoring declare group before location but reverse them in `terraform.tfvars.example` (lines 1–6). Development landing zone groups peerings near hub inputs in its example at lines 6–10 and last in `variables.tf:61–69`. JobAssistant Development groups monitoring inputs together in its example at lines 13–14 versus declarations at 16 and 56. | Choose matching declaration and example order or allow task-based grouping. The differences affect navigation. No missing required example key was found. |
| Formatting | Lower snake case and aligned assignments recur. Compare multiline singleton lists in `platform/connectivity/main.tf:11–13,21–23` with inline lists in `landing-zones/development/main.tf:15,24`. The first places location before group, while `modules/key-vault/main.tf:2–4` reverses them. Monitoring and landing zone main files lack a final newline while Management's ends with one. | Decide whether to prescribe list layout, argument order or final newlines. These are textual observations only. |
| Comments and empty outputs | Management's provider comment explains authorization at line 3. `management-groups/main.tf:1,23,38` divides multiple sections, while Management and Connectivity variables each start with a single heading. Monitoring's `outputs.tf:1` anticipates future outputs. Connectivity, Development landing zone and both applications leave that file empty. | Decide whether headings aid navigation in single-section files and whether empty outputs files should stay blank. The engineering principle favors comments explaining rationale. No output requirement follows from file presence. |

No convention changes, renames or infrastructure actions are approved by this review. Awaiting owner decisions.

## ALZ-18 follow-up — Provider file endings

Python 3.14.11 byte comparisons confirmed that all eight files end with exactly one LF after the closing brace. Only the four missing LF bytes were added. All other bytes were preserved. No Terraform commands or Git writes were performed.

| File | Result |
|---|---|
| `applications/jobassistant/development/providers.tf` | Added one LF |
| `applications/jobassistant/github-oidc/providers.tf` | Added one LF |
| `bootstrap/providers.tf` | Unchanged |
| `landing-zones/development/providers.tf` | Added one LF |
| `management-groups/providers.tf` | Unchanged |
| `platform/connectivity/providers.tf` | Unchanged |
| `platform/management/providers.tf` | Unchanged |
| `platform/monitoring/providers.tf` | Added one LF |

## ALZ-18 follow-up — Backend examples

Removed the blank line before `key` and aligned its assignment in the `backend.tf.example` files under `applications/jobassistant/development`, `applications/jobassistant/github-oidc`, `platform/monitoring` and `landing-zones/development`. Added the missing final LF in the last two files. The other four examples were unchanged.

Python 3.14.11 verified that all eight examples place `key` immediately after `container_name`, align assignment operators in column 26 and end with exactly one LF. Byte comparisons confirmed that only the approved whitespace changed. All arguments, including existing `subscription_id` entries, values, placeholders, comments and state keys were preserved. No local `backend.tf` files were edited. No Terraform commands or Git writes were performed.

## ALZ-18 follow-up - Version file endings

Added one final LF to `landing-zones/development/versions.tf`, `applications/jobassistant/development/versions.tf` and `applications/jobassistant/github-oidc/versions.tf`.

Python byte comparisons confirmed that all eight nonempty `versions.tf` files end with exactly one LF after the closing brace. All other bytes were preserved and `platform/monitoring/versions.tf` remained empty. No Terraform commands or Git writes were performed.

## ALZ-18 follow-up - Output files

Removed the placeholder comment from `platform/monitoring/outputs.tf`. All five files without outputs are now zero bytes.

Static review found all nine `outputs.tf` files consistent with the engineering principles on comments, root module structure and resource references. The principles call for creating the file without requiring initial outputs. The four populated files contain 14 described outputs. Each uses a direct resource attribute or a declared Key Vault module output. No secret values are exposed.

The initial check stopped before editing because the placeholder had no trailing LF. After correcting that expectation, Python byte comparisons confirmed that every other Terraform file was unchanged, including all output identifiers, descriptions and references. No Terraform commands or Git writes were performed.

## ALZ-18 follow-up - Main file formatting

Reviewed all nine `main.tf` files. Six changed.

- Placed location before resource_group_name in the Bootstrap storage account, Key Vault resource, JobAssistant service plan and Linux web app.
- Matched Development's virtual network and subnet to Connectivity, including argument order and multiline address_space and address_prefixes lists.
- Aligned the Platform and Landing Zones name assignments and separated the parent ID with a blank line, matching the other three management groups.
- Added final LF bytes in Monitoring, Development and JobAssistant Development.

Bootstrap, Connectivity and Development already aligned assignments within contiguous groups. Connectivity, Management and JobAssistant GitHub OIDC remained byte-for-byte unchanged.

The optional Python HCL parser was unavailable. An initial static check grouped a nested map with its enclosing assignment and stopped before writing. The corrected Python check compared assignments at the same indentation level. All nine files passed alignment and single final LF checks. Network layouts and management group spacing matched their reference blocks.

Before-and-after comparisons preserved block order, comments and each group's argument names and expressions after normalizing assignment spacing, argument order and the two list layouts. This includes identifiers, references, dependencies and security settings. All Terraform files matched the expected bytes after only the listed edits. No Terraform commands or Git writes were performed.

## Consolidated correction set — 27 December 2026

**Four proposed documentation corrections across four files. Zero formatting corrections, zero recommended changes to infrastructure behavior and no review blockers.** Each row counts once, including paired changes. These proposals await owner review. They describe the current working tree and supersede earlier open observations for this review. Earlier entries remain historical evidence.

### Proposed edits

| ID | File and current content | Proposed wording | Reason |
|---|---|---|---|
| 1 | `bootstrap/variables.tf:24` — “Name of the Blob Container used to store the Terraform state file.” | “Name of the Blob Container used to store Terraform state files.” | All eight backend examples use `tfstate` with independent keys. The singular suggests the shared container holds only one state. Keep the default and example omissions. |
| 2 | `management-groups/variables.tf:2` — “Management Group ID of the existing Azure Tenant Root Group.” | “Azure resource ID of the existing Tenant Root Management Group.” | Match the root README terminology and distinguish the parent resource ID passed directly to `parent_management_group_id` in `main.tf:7,30` from a bare tenant GUID. The three Subscription IDs are supplied as bare IDs and prefixed in the associations. Keep the placeholder and expressions. |
| 3 | `management-groups/variables.tf:7` — “Azure Subscription ID assigned to the Management Management Group.” and `management-groups/outputs.tf:7` — “Resource ID of the Management Management Group.” | “Azure Subscription ID assigned to the Management Group named Management.” and “Resource ID of the Management Group named Management.” | Distinguish the display name from the resource type without repeating adjacent words. Keep `management_subscription_id`, `management_management_group_id`, the Azure names and all references. |
| 4 | `management-groups/main.tf:1,24,40` — `# Platform`, `# Landing Zones`, `# Subscription Assignment` | Retain the section breaks. Replace the headings respectively with `# Platform groups shared services separately from workloads.`, `# Landing Zones keeps workload governance separate from platform services.` and `# Each Subscription inherits governance from its namesake leaf group.` | The headings repeat the immediately visible blocks. Explain the hierarchy and placement rationale while retaining navigation across the three sections. See Architecture, Management Group Hierarchy, and Engineering Principles, Code Documentation. |

These edits affect descriptions and comments only. No identifier, input contract, provider argument, dependency, state address, backend key or permission would change.

### Cross-deployment checks and preserved decisions

- **Variables and examples.** All 79 assignments follow declaration order, with compatible literal forms, no extra keys and no missing required keys. Bootstrap omits only defaulted `resource_group_name` and `container_name`. Its explicit region matches the default. The hub and Connectivity group, monitoring group and workspace, and JobAssistant group agree across producer and consumer examples. Preserve the grouping in the [tfvars review](tfvars-standardization-report.md).
- **Language and layout.** All 94 variable and 14 output descriptions end in periods. Subscription capitalization, resource names, acronyms, units and shared descriptions reflect the [variable review](variable-standardization-report.md). The bootstrap output labels and vault descriptions are consistent within their interfaces. No prescribed output sentence pattern warrants rewriting them. Assignment columns align within contiguous groups at the same depth. Indentation, block separation, matching network lists and final newlines agree. Inline OIDC audiences and example firewall literals have different contexts from network resource lists. Five blank outputs files and the empty Monitoring version file remain empty. Management’s provider and backend comments explain authorization and state placement.
- **References and naming.** Role labels, including `backend`, `hub`, `monitoring` and the approved `central`, identify their purpose. Managed groups, subnets, associations, plans and diagnostic targets use resource attributes. The reverse peering in `landing-zones/development/main.tf` uses the external group input and the looked-up hub name and ID across the two directions. Connectivity owns that group. Similarly, Management Groups does not own the subscriptions. Neither case requires a new dependency. Preserve separate states and data lookups.
- **Providers and state.** The eight distinct example keys match the architecture, including temporary Development for Platform Management. Keep explicit Management backend Subscription selection in Connectivity, Platform Management and the Development landing zone. The other five examples omit it. Their effective backend context cannot be inferred from provider targets. Preserve aliases, OIDC’s separate AzureAD provider, Management’s registration and vault protections, and child provider inheritance. [D03](implementation-plan.md) excludes Monitoring’s empty `versions.tf` and AzureRM 5.0.1 lock from alignment. Copying the other seven roots’ and child’s `~> 4.0` constraint would exclude that selection.
- **Configuration and security.** Preserve the established hierarchy names, Bootstrap defaults, workload diagnostic name, development-specific OIDC labels and immutable IDs in the subject. The OIDC README specifies that environment. The SQLite setting contains a path expression. No embedded credential or secret output was found. The vault example pairs public access with Deny, None, an approved /32 placeholder and no subnet rules. Seven days and disabled purge protection belong to temporary Development. Keep permanent Management settings and state separate.
- **Increment boundary.** All 13 child inputs are supplied. The managed group supplies name and location, client data supplies tenant ID and ten settings pass through. The three outputs match by reference and description. Only `owner_principal_id` and `owner_role_definition_name` lack references. [Increment 4](key-vault-implementation.md#increment-4--reusable-vault-and-management-integration--2026-12-27-utc) deliberately stops before the owner assignment and supersedes earlier validation requirements. Example values grant no access. Adding RBAC, enforcing input restrictions or changing provider versions would require separate review.

### Evidence and limits

Workflow A covered the requested static comparison in sandbox `alz` on the branch and HEAD recorded above, including existing edits and the untracked module. Reviewed AGENTS.md, project instructions, engineering principles, architecture, relevant README sections and ALZ-18 decisions. Git 2.47.3 read-only inspection and Python 3.14.11 filesystem and text checks covered 60 files across eight roots and one child. Each root supplied all seven requested filenames. The child supplied main, variables, outputs and versions. An initial shell path expansion failed and explicit paths succeeded. Private configuration, caches, plans and state were excluded. No Terraform execution, Azure access or Git writes. Static evidence cannot establish provider compatibility, effective access, live state or deployment readiness. Only this report was appended. **Awaiting owner review.**

## Implementation of corrections 1–3 — 27 December 2026

The owner approved corrections 1–3 and rejected correction 4. All four descriptions now match the approved wording in the consolidated table above.

| Correction | Updated description locations |
|---|---|
| 1 | `bootstrap/variables.tf:24` |
| 2 | `management-groups/variables.tf:2` |
| 3 | `management-groups/variables.tf:7` and `management-groups/outputs.tf:7` |

**Workflow C verification.** In sandbox `alz`, Python 3.14.11 captured the current bytes of all 60 reviewed files before editing. After writing, it reread each file and checked the four complete description lines against the approved text. Restoring only those lines in memory reproduced the three original files byte-for-byte. The other 57 files matched their originals exactly, including `management-groups/main.tf` and its Platform, Landing Zones and Subscription Assignment headings.

Only this report was appended. No Terraform execution, Azure access or Git writes. No deviations or blockers. Awaiting owner review.

## Final sanity check after 742b5b0 — 27 December 2026

**Static standardization checks passed across 60 files.** No outstanding Terraform correction, unintended infrastructure change or new security exposure was identified. Two documentation findings remain. The unfinished vault still requires owner review and host validation.

### Commit and working tree

Workflow A, sandbox `alz`, branch `feature/ALZ-18-deploy-centralized-key-vault`. Reviewed AGENTS.md, project instructions, engineering principles, architecture, ALZ-18 decisions and reports. Git 2.47.3 inspection compared parent `74cd757`, HEAD `742b5b0` and the working tree before this append. The index had no staged changes.

- **Committed.** Of 38 changed files, 34 are root Terraform sources or examples. The others are the Subscription capitalization rule and examples in the engineering principles and three standardization reports. The Management root changes are confined to variable descriptions, heading removal and example layout. Its main and outputs files are empty in both commits. No child module, provider lock change, private backend, live tfvars, plan or state was added.
- **Uncommitted.** The Management main and outputs files add the `azurerm_resource_group.security` Resource Group, client configuration lookup, module call and three exports. The four child Terraform files and module README are untracked. The implementation record has an unstaged Increment 4 addition and the readiness review is untracked. This is the expected separation. The untracked child must accompany the caller when the owner eventually records that increment.
- **Evidence.** Python 3.14.11 compared all 56 tracked files between revisions, including variable types and defaults by name, normalized assignments and example values, provider and version text excluding final LF, and backend fields. Inspection of the main and output diffs confirmed preserved block membership, expressions and references. Across the current 60 files, reversing only the four approved descriptions in memory reproduced the pre-correction SHA-256 of concatenated file bytes in sorted path order, `ad8e414b1ea163d10038107cb730d8f42c181e1f0939cab332a9d55b482d58db`. This includes the unfinished child and Management integration.

### Consistency and security

- The eight roots and child contain 94 typed variables and 14 described outputs. All 79 example assignments in 39 groups match declaration order and compatible literal types. Only Bootstrap’s two defaulted names are omitted. Role-based names, capitalization, punctuation, grouping, indentation, alignment, list layouts and file endings agree with the reviewed decisions. Corrections 1–3 are present. The three Management Groups headings remain as directed when correction 4 was rejected.
- The eight backend examples have distinct architecture-listed keys. Preserve the bootstrap boundary, Management storage, separate phase keys, existing backend Subscription fields, provider aliases and configurable Management target. Monitoring’s empty versions file and 5.0.1 lock remain excluded by D03. Management locks AzureRM 4.81.0. Static review cannot confirm schema compatibility or effective authentication.
- Managed resource references, external data lookups, 13 child arguments and three output mappings agree. The child inherits AzureRM. Recovery and purge on destroy stay disabled. The Development example retains RBAC, seven days, purge protection off, default Deny, bypass None, a public /32 placeholder and no subnet rules. Permanent Management requires 90 days and purge protection. The module does not enforce those settings. Verify actual inputs in the authorized host plan. The two owner inputs remain unused pending the separate assignment. No vault secrets are managed or exported. OIDC retains immutable IDs, environment scope and the existing Resource Group grant.

### Outstanding documentation findings

1. **Report coverage and status.** `docs/reports/ALZ-18/README.md` indexes nine reports. It omits the three committed reports (`variable-standardization-report.md`, `tfvars-standardization-report.md` and this review) and the untracked `implementation-readiness-review.md`. It still describes ALZ-16 as open and the group review as pending. Project instructions record ALZ-16 closure. The working implementation record confirms Increment 3 acceptance and pending Increment 4 host checks. Reconcile the index, dependencies and review status at the documentation checkpoint. Both standardization reports end their numbered sections with Section 4 awaiting review. A commit alone does not establish owner acceptance.
2. **Validation guidance differs by revision.** This committed review links to an Increment 4 heading present only in the working copy of `key-vault-implementation.md`. The committed record still directs readers to D19 negative tests. The readiness review predates the owner’s revised input decision. `platform/management/README.md:7,68` describes the committed foundation and still directs negative plans. Preserve historical evidence and make the current validation instructions and link target available with the implementation. The working Increment 4 entry supersedes the previous validation assumptions. Those specific diagnostics cannot be expected from the current declarations.

**Check limitations.** The full commit whitespace check reported 34 single-space context lines inside fenced historical diffs, 32 in the tfvars report and two in the variable report. The Terraform and example check and tracked working-tree whitespace check were clean. Preserve the diff evidence. No review blocker or scope deviation. Only this report was appended. No Terraform execution, Azure access, Git writes or deployment verification. Awaiting owner review.
