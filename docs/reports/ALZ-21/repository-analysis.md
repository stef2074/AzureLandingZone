# ALZ-21 repository analysis

**Workflow C — Implementation · Stage 2 · 2026-12-23 · Awaiting project owner review**

## Scope and conclusion

[ALZ-21 — Update Project Documentation](https://sjs-org.atlassian.net/browse/ALZ-21) and the [Stage 1 approval](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10261) establish seven documentation targets. The owner approved requirements analysis on 23 December 2026. Workflow C applies because the work item requires controlled documentation changes and owner review. Authorization covers read-only analysis and saving this report alone. The usual report index is outside this authorization.

The central documentation still assigns Terraform work to the sandbox, understates completed infrastructure and overstates Key Vault progress. The approved operating model places **all Terraform execution on the host using KeePassXC and KWallet**. Docker Sandbox `alz` supports Codex-assisted development. Workstation credentials stay outside the sandbox. Historical checks confer no deployment authority.

The approved order is **ALZ-21 → ALZ-16 → ALZ-18**. The outstanding work is isolated in a stash. The open scope question concerns older authentication procedures in deployment READMEs beyond the permitted corrections.

## Repository baseline and preservation

| Observation | Evidence before saving this report |
| --- | --- |
| Environment | Docker Sandbox `alz`, direct host workspace at `/home/stef/Code/AzureLandingZone` |
| Access | Codex repository inspection, Git 2.47.3 and read-only Jira access |
| Branch | `doc/ALZ-21-update-project-documentation`, no upstream configured |
| HEAD | `bcddbb1`, merge of ALZ-17 documentation PR #9 |
| Local references | `main`, `origin/main` and `feature/ALZ-18-deploy-centralized-key-vault` at `bcddbb1` |
| ALZ-16 branch | `feature/ALZ-16-configure-docker-sandbox` at `b7d567a`, before the ALZ-17 merge |
| Working tree | Clean, no staged changes or non-ignored untracked files |
| Remote freshness | No fetch performed. Remote-tracking references reflect the local snapshot only. |

Direct workspace changes affect the host immediately. Git reported one stash, `stash@{0}`, named “Preserve ALZ-16 and ALZ-18 work before ALZ-21” on the ALZ-18 feature branch. Its commit is `7277d13420b5eca9224c32884525465bed66f811`. The object ID identifies the snapshot even if stash numbering changes.

| Stashed file | Change |
| --- | --- |
| `.sbx/alz-18-migration-review.md` | Added |
| `.sbx/azure-tools/azure-tools.yaml` | Added |
| `.sbx/platform-management-consistency-review.md` | Added |
| `docs/reports/ALZ-16/ALZ-16-credential-assessment.md` | Added |
| `docs/reports/ALZ-16/ALZ-16-proposal.md` | Added |
| `docs/reports/ALZ-16/ALZ-16-secret-delivery-assessment.md` | Added |
| `docs/reports/ALZ-16/ALZ-16-terraform-credential-assessment.md` | Added |
| `platform/management/README.md` | Modified |
| `platform/management/main.tf` | Modified |
| `sbxenv.yaml` | Added |

No stashed path overlaps the seven authorized targets. Only stash metadata and filenames were inspected. Earlier assumptions about sandbox authentication may conflict with current policy when work resumes. Preserve both feature branches and the stash without restoring it onto ALZ-21. State-changing Git operations remain owner-only. Ignored sandbox artifacts, local reports, backend files, variable files, state, backups and provider caches are outside scope. The committed baseline excludes pending implementation work.

## Jira reconciliation

The Jira search returned 19 issues. Status records work-item disposition. Repository definitions establish configured resources. Neither establishes current Azure conditions.

| Work items | Jira status and supporting evidence |
| --- | --- |
| ALZ-1 through ALZ-5 | To Do. These broader items cover Bootstrap, Platform, Landing Zones, Shared Modules and Documentation. |
| ALZ-6 through ALZ-8 | Done. Backend bootstrap, Management Group hierarchy and subscription assignments. |
| ALZ-9 through ALZ-11 | Done. Connectivity, Development Landing Zone and monitoring. |
| ALZ-12 through ALZ-15 | Done. JobAssistant hosting, GitHub OIDC, immutable identifiers and SQLite persistence. |
| [ALZ-16](https://sjs-org.atlassian.net/browse/ALZ-16) | In Progress. The owner recorded prior documentation approval and PR #7. Assessment, configuration and operational acceptance remain outstanding. The older sandbox Terraform requirements conflict with the revised ALZ-21 approval. |
| [ALZ-17](https://sjs-org.atlassian.net/browse/ALZ-17) | Done. The 21 December completion comment supersedes interim checklist and report statuses. Backup and recovery verification and credential rotation remain deferred or planned. |
| [ALZ-18](https://sjs-org.atlassian.net/browse/ALZ-18) | To Do, deferred until after ALZ-16. Historical approvals and partial engineering work do not establish deployment. |
| ALZ-21 | To Do in Jira. The owner approved Stage 1 and authorized Stage 2 separately. |

## Infrastructure and state evidence

The eight deployment roots have independent Terraform state boundaries. The backend examples and Platform Management README identify the following keys. The two Management environments share a root and retain separate histories. Key names alone cannot establish remote object existence or ownership.

| Root and deployment documentation | Configured responsibilities | State key |
| --- | --- | --- |
| [Bootstrap](../../../bootstrap/README.md) | Backend Resource Group, Storage Account and Blob Container in Management | `bootstrap.tfstate` |
| [Management Groups](../../../management-groups/README.md) | Five groups and three subscription associations | `management-groups.tfstate` |
| [Connectivity](../../../platform/connectivity/README.md) | Hub VNet, GatewaySubnet, Shared Services subnet, NSG, Route Table and associations | `platform-connectivity.tfstate` |
| [Management](../../../platform/management/README.md) | Provider and input foundation. Committed main.tf is empty and the README records no resources or outputs. | Temporary `platform-management-development.tfstate` and permanent `platform-management.tfstate` |
| [Monitoring](../../../platform/monitoring/README.md) | Management Log Analytics Workspace and diagnostic settings for all three subscriptions’ Activity Logs | `platform-monitoring.tfstate` |
| [Development](../../../landing-zones/development/README.md) | Spoke networking and both directions of hub peering | `landing-zone-development.tfstate` |
| [JobAssistant Development](../../../applications/jobassistant/development/README.md) | Linux App Service hosting, diagnostics and SQLite configuration | `application-jobassistant-development.tfstate` |
| [JobAssistant GitHub OIDC](../../../applications/jobassistant/github-oidc/README.md) | Entra application, service principal, federated identity credential and Azure role assignment | `application-jobassistant-github-oidc.tfstate` |

The configured Tenant Root contains Platform and Landing Zones. Platform contains Management and Connectivity, each with its corresponding subscription. Landing Zones contains Development and its subscription. ALZ-6 covers completed backend work. Bootstrap describes the initial local state and subsequent migration to Azure Storage. No current state contents or live membership were inspected.

Development owns a Resource Group, VNet, subnet, Network Security Group (NSG), Route Table, both subnet associations and two peerings between Development and the Connectivity hub. This does not establish live routing or App Service VNet integration.

JobAssistant hosting owns a separate Resource Group, App Service Plan, Linux Web App and diagnostic setting. The Management provider discovers the shared workspace for HTTP, console and platform logs. Terraform sets `ConnectionStrings__JobAssistant` to use `/home/data/jobassistant.db`. The application creates the directory and database, applies migrations and owns the data. SQLite requires a single instance under the documented design. The independent OIDC identity has Website Contributor at the application Resource Group scope. The external application repository's CI/CD workflow status remains unverified.

Centralized Key Vault is planned. The [approved ALZ-18 plan](../ALZ-18/implementation-plan.md) retains temporary Development validation, authorized cleanup and separate approval for permanent Management deployment. The intended design includes a dedicated Resource Group, reusable vault module and owner Key Vault Secrets Officer assignment scoped to the vault. Secret values stay outside Terraform. The tracked backend example selects the temporary key. No tracked vault module implementation was present.

## Seven affected documents

### 1. [Project README](../../../README.md)

| Required deliverable | Baseline assessment |
| --- | --- |
| Project overview and objectives | Present and useful |
| Architecture overview | Missing |
| Management Group and subscription hierarchy | Missing |
| Implemented infrastructure and services | Partial status list |
| Development and JobAssistant overview | Partial, with dependencies and ownership unclear |
| Terraform deployment structure and state management | Missing |
| Repository structure | Present. Intended directories need qualification. |
| Current status | ALZ-17 and ALZ-18 incorrectly listed as In Progress. Execution order absent. |
| Tools and engineering workflow | Obsolete sandbox Terraform assumptions and active references to retired `alz-17` |
| Documentation references | Present. Sandbox guide maturity and historical authentication scope need clarification. |

Current Status, Completed, In Progress, Planned, Repository Structure, Technologies, Documentation and Development Workflow contain the main discrepancies. The existing objectives, license, workflow roles and useful references remain valid. The directories `modules/`, `modules/key-vault/`, `scripts/` and `shared/` exist locally without tracked implementations. They remain intended structure.

### 2. [Architecture](../../architecture.md)

- **Hierarchy and subscriptions, lines 11–34.** The initial-design wording understates completed configuration. Proposed services and live membership require separate qualification.
- **Platform Management, lines 36–64.** Present-tense vault deployment claims conflict with the committed foundation and ALZ-18 deferral.
- **Connectivity and Monitoring, lines 66–101.** Development networking, both peering resources and JobAssistant logging dependencies are missing from the overview. Dedicated Development and application coverage is absent.
- **Development Environment, lines 103–126.** The execution diagram and host restrictions reflect the earlier model.
- **Repository Structure and Design, lines 128–224.** The tree omits `docs/tutorials/` and describes integrated documentation as pending. Intended directories and module examples can be mistaken for implemented resources.
- **Terraform State and Bootstrap, lines 226–265.** Future-tense wording conflicts with completed work. The state list omits the temporary Management key.
- **Decisions, lines 313–478.** Preserve Decisions 001–016. Decisions 014–016 record earlier sandbox execution, credential injection and limited host verification boundaries. Current guidance must distinguish those historical decisions from today's policy.
- **Future Enhancements and Terraform Authentication, lines 480–537.** External CI/CD status remains uncertain. The text and authentication diagram retain obsolete sandbox Terraform readiness and retired environment guidance.

### 3. [Docker Sandbox](../../docker-sandbox.md)

Purpose and Scope, the ALZ-17 documentation boundary, Development Environment Architecture, Environment Assessment, Required Tooling and Sandbox Configuration combine planned setup with evidence that `alz` already supports this session. Authentication, dynamic injection, Azure MCP Server, network isolation, remote state, lifecycle, security and Operational Validation mix historical procedures with pending capability checks.

The tooling table and checklist still require sandbox Terraform providers, authentication and backend validation. These requirements are superseded. Preserve the scope of historical ARM and Blob observations and the unexecuted status of the removal procedure. Current Git inspection and Jira read access establish limited capabilities only.

Outstanding ALZ-16 concerns include reproducible configuration, applicable tooling, Jira and GitHub integration capabilities, workspace persistence and isolation, network policy, credential boundaries, lifecycle and recovery, approved read-only Azure MCP discovery with effective least-privilege RBAC, operational validation and owner acceptance.

### 4. [Engineering principles](../../engineering-principles.md)

Development Environment and Reproducibility and Isolation (lines 140–153) assign Terraform operations to the sandbox. Owner-operated local Terraform and Authentication and Azure Discovery (lines 155–174) retain the historical exception and retired sandbox. The Terraform workflow around line 185 and deployment prerequisite at line 371 depend on the execution environment. Existing least privilege, credential isolation, independent state, plan review, incremental validation and explicit deployment authorization remain applicable.

### 5. [Project instructions](../../project-instructions.md)

Sandbox and Integration Readiness (lines 50–58), Terraform Engineering and Security and validation guidance (lines 62–74) require consistent host and sandbox responsibilities. The file measured **7,984 characters**, leaving 16 under the 8,000-character limit. Workflow, approval and security requirements remain binding.

### 6. [AGENTS.md](../../../AGENTS.md)

The ALZ-specific validation configuration (lines 2004–2009), secret management and authorized environments (2798–2802), execution requirements (3735), state safeguards (3742), readiness instructions (3756) and ALZ-17 exception (3763–3775) are interdependent. The standard explicitly assigns initialization, formatting, validation, planning and deployment to the sandbox. The historical exception limits host verification to a specific earlier exercise.

Only applicable project-specific settings fall within scope. The master template, collaboration model, workflow definitions, authorization checkpoints, security controls, owner-only Git operations and reporting conventions remain protected. Instruction changes require explicit owner approval.

### 7. [JobAssistant GitHub OIDC README](../../../applications/jobassistant/github-oidc/README.md)

Line 15 implies that immutable IDs maintain trust through renames. The [configured subject](../../../applications/jobassistant/github-oidc/main.tf) contains the owner name and ID, repository name and ID, and environment. IDs protect against name reuse. A rename can change the subject and require a federated credential update. [Decision 011](../../architecture.md#decision-011) already describes this correctly. Only the explanatory statement is in scope. Federation configuration remains unchanged.

## Existing evidence and limits

The [ALZ-17 index](../ALZ-17/README.md), [validation report](../ALZ-17/validation-report.md), [tutorial](../../tutorials/terraform-keepassxc-authentication.md), [Decision 016](../../architecture.md#decision-016) and Jira completion comment record the owner's Python, KeePassXC and KWallet workflow with a dedicated Entra service principal. The owner verified initialization, validation, locking and release, a non-deploying plan and credential isolation after exit in Platform Management targeting temporary Development with the Management backend.

AzureRM 4.81.0 proposed one Resource Group in eastus2, zero changes and zero destructions. No apply or state migration occurred. The tested revision was unrecorded and differs from the empty committed foundation. This evidence cannot establish readiness for every root or grant deployment authority.

The [ALZ-18 index](../ALZ-18/README.md), [credential review](../ALZ-18/credential-injection-review.md), [configuration report](../ALZ-18/local-configuration-report.md) and [remote-state report](../ALZ-18/remote-state-readiness.md) record successful ARM subscription listing and scoped metadata reads through host injection. A Blob REST listing for the temporary key prefix returned HTTP 200 with zero entries and no continuation. A properties request returned HTTP 404 with `BlobNotFound`. Those observations cannot establish current ownership, history, leases, Terraform login, provider access, backend writes or locking.

ALZ-17 recorded successful historical Markdown, relative-link, fragment, decision and scope checks. Their results apply to the tested revisions. No completed tests were repeated. Acceptance of future changed links, document consistency and the changed-file list remains outstanding.

## Risks, exclusions and owner review

| Risk | Impact and boundary |
| --- | --- |
| Historical policy mistaken for current authority | Decisions 014–016, earlier reports and retired `alz-17` references retain their original context. No new architecture or permissions follow. |
| Deployment guidance conflicts with current policy | The seven-file limit leaves older authentication procedures outside the permitted corrections. Owner acknowledgement is outstanding. |
| Partial readiness presented as completion | ALZ-16 remains open. Historical REST checks and the owner plan have different scopes. |
| Pending work mistaken for deployed infrastructure | Preserve the stash, independent state histories, ALZ-18 approvals and separate application CI/CD uncertainty. |
| Instruction or documentation regression | Protect the master template, project instruction limit, existing workflow and security controls. Decision and dynamic injection heading anchors have inbound links. |
| Unrelated changes | Terraform, backend examples, lock files, local configuration, historical engineering reports and the tutorial remain outside scope. |

**Scope question for the owner.** Deployment READMEs for bootstrap, Management Groups, Connectivity, Management, Monitoring, Development and both JobAssistant roots retain earlier Azure CLI, local exception or sandbox prerequisites. Platform Management explicitly requires sandbox readiness. The OIDC README authorization covers only the rename statement. The tutorial also preserves the limited historical verification context. Does the owner accept leaving these procedures unchanged under ALZ-21 and recording the wider inconsistency for separate follow-up?

The initial shell search using brace expansion failed under the available shell. Repeating the search with explicit filenames succeeded. No Terraform or Azure commands, state-changing Git operations, Jira writes, installations or live infrastructure checks were performed. This report is the sole authorized Stage 2 file creation. The analysis covers all ten README deliverables and seven document targets. Stage 2 acceptance remains pending. Stage 3 has not begun.
