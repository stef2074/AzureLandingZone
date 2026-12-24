# ALZ-16 — Establish Standardized Development Workflow and Integration Readiness

**Workflow C · Stage 3 · 2026-12-24 · Proposed for owner review**

Establish a reproducible `alz` workspace and demonstrate the approved development workflow across ChatGPT, Codex, Jira, GitHub and read-only Azure discovery. Preserve host-only Terraform, existing infrastructure and state. [ALZ-16](https://sjs-org.atlassian.net/browse/ALZ-16) remains In Progress. This plan authorizes no execution.

## Evidence and scope

[Owner approval 10270](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10270) supersedes the pending label and corrects criterion 1 in the [repository analysis](repository-analysis.md). Retain the approved report unchanged. **ChatGPT has demonstrated Jira creation, description updates and comment creation.** Codex has read-only Jira access. Its permissions say nothing about ChatGPT’s write capability. Recover the existing transition record before considering any gap. Do not repeat successful actions.

Use the [reconciliation decision](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10269), [AGENTS.md](../../../AGENTS.md), [project instructions](../../project-instructions.md), [engineering principles](../../engineering-principles.md) and [sandbox guide](../../docker-sandbox.md). Workflow C applies because configuration, validation and documentation will require separate reviews. Use Workflow A for unresolved vendor questions and a separately approved Workflow B plan only for material gaps requiring experimentation.

The following ledger uses Jira order and the approved baseline of three satisfied, eight partially satisfied and two unverified criteria. Each open row identifies its completion evidence.

| # | Criterion and baseline | Evidence to retain or obtain |
| --- | --- | --- |
| 1 | Jira — partial | Retain 10270 and Codex reads. Increment 2 recovers transition attribution and outcome. |
| 2 | GitHub — partial | Retain PRs #7–10 and owner synchronization evidence. Increment 2 establishes access by role and required capabilities. |
| 3 | Documentation before assessment — satisfied | [10244](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10244) confirms six approved documents and PR #7. No repeat review. |
| 4 | Reproducible sandbox — partial | Reuse [ALZ-21 resumption](../ALZ-21/validation-report.md). Increments 3–4 establish reproducibility, lifecycle, isolation and recovery. |
| 5 | Azure MCP — unverified | Increments 5–6 establish credential controls, effective RBAC and supported discovery results. |
| 6 | Tool readiness — partial | Retain Codex and Git use, [Azure CLI 2.94.1 REST evidence](../ALZ-18/credential-injection-review.md) and ALZ-17. Increments 1 and 4 close version, authentication and connectivity gaps. |
| 7 | Host authentication and subscription discovery — partial | Retain ALZ-17 and the [three enabled subscriptions](../ALZ-18/local-configuration-report.md). Increments 5–6 establish current discovery identity and scope. |
| 8 | Scoped host backend — satisfied | Reuse [ALZ-17 validation](../ALZ-17/validation-report.md) without further backend activity. |
| 9 | Development and Git workflow — partial | Increment 2 settles conventions. Increment 7 records the real handoff and Stage 8 supplies integration evidence. |
| 10 | Approval and security boundaries — partial | Preserve [ALZ-21 review](../ALZ-21/implementation-review.md). Increments 1–7 document approvals, access controls, isolation and agent responsibilities. |
| 11 | Documentation synchronization — satisfied | [ALZ-21 closure](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10268) confirms repository and ChatGPT synchronization. Reconcile only subsequent changes at Stages 7–8. |
| 12 | Jira results — partial | Retain 10244, 10269 and 10270. Capture authorized checkpoint references and final evidence in Jira through Stage 8. |
| 13 | Owner acceptance — unverified | Stage 8 requires explicit ALZ-16 acceptance and recorded disposition of every remaining limitation. |

[Decision 016](../../architecture.md#decision-016) covers owner-operated host authentication with KeePassXC and KWallet, initialization, validation, remote lock acquisition and release and a temporary Development plan in `platform/management` using AzureRM 4.81.0 and the Management backend. The tested revision is unknown. No apply, migration, permanent Management or other root is covered. The [Blob REST observations](../ALZ-18/remote-state-readiness.md) add no backend assurance. All Terraform activity, including formatting, provider checks and authentication, stays exclusively on the host. No Terraform run is proposed. ALZ-18 remains deferred. Infrastructure, workload CI/CD, unrelated tooling and master template changes are excluded.

## Stage 4 — Proposed increments

**Approval rule for every increment.** Obtain owner approval of this plan and explicit authority for the first increment before starting. Confirm the prior result, environment, permissions, allowed operations and evidence needed before each subsequent increment. Present the change, narrow validation, limitations and sanitized evidence for owner acceptance before advancing. Record approvals separately from instructions to proceed. Stop on conflicting evidence, unexpected access or scope changes and return to the affected stage for approval. No automatic host fallback.

### 1. Assess the environment and protect existing work

Start from the accepted documentation. Consult applicable official Docker, Git, GitHub, Atlassian, Codex and Microsoft documentation for supported behavior and syntax. Use existing records first and request sanitized local output only for unresolved facts. Record host OS, Docker Sandboxes version, workspace mode, repository mapping, container identity, installed tools and sources, authentication method, effective permissions, approval settings, filesystem and network restrictions. Use host inventory records for any missing Terraform CLI and provider facts. Lock files alone show selection.

At planning, local `main` and cached `origin/main` point to `92dc1e5`. The ALZ-16 branch `feature/ALZ-16-configure-docker-sandbox` remains at `b7d567a`, missing ALZ-17 and ALZ-21. Protect the untracked reports, temporary `sbxenv.yaml`, ALZ-18 branch at `bcddbb1` and mixed stash `7277d13`. Record the full stash identity and inventory by path before any owner operation. Stash positions can change.

**Exit evidence and decision.** Present a versioned readiness inventory, unresolved access gaps and a preservation checklist. Obtain owner agreement on the working baseline and assessment before configuration. Missing prerequisites block dependent activity only.

### 2. Resolve integration evidence and the Git workflow

Use Jira history, existing comments and owner records to identify the prior transition’s issue, actor, interface, timestamp and previous and resulting status. A status alone cannot establish which integration performed it. If attribution remains unavailable, record the gap for owner disposition. Do not transition an issue to generate evidence.

Map ChatGPT planning and review, Codex repository inspection and owner Git responsibilities to required GitHub interfaces for `stef2074/AzureLandingZone`. Record supported connector or CLI, authenticated identity, least privileges and evidence for repository, branch, file, PR, diff, review and check visibility where required. Use existing PRs and approved read-only inspection for gaps. Reserve pushes, PR actions, merges and cleanup for the owner. Confirm branch protections, review requirements, exact branch prefix given historic `doc/` and `docs/` usage, work-item commits, PR Summary/Changes/Validation, merge strategy, synchronization and cleanup.

**Owner-only branch checkpoint.** After preservation and workflow approval, have the owner confirm remote freshness, ancestry and any unique work. Prefer fast-forwarding the existing ALZ-16 branch to synchronized main if eligible. If divergent or obstructed by local files, stop for an owner-approved reconciliation strategy. Avoid reset, force push, blanket stash application, pop or deletion. Compare only ALZ-16 candidates from the preserved snapshot against current policy. Keep ALZ-18 material separate.

**Exit evidence.** Obtain owner confirmation of the selected branch including the approved baseline, preserved files, stash and ALZ-18 references, plus the capability matrix and approved Git conventions. Resolve missing access before dependent work.

### 3. Define and implement the minimum reproducible configuration

Depends on the accepted assessment and safe branch. Present the exact supported configuration format, versions, dependency sources, network destinations, recovery procedure and proposed file diff for approval before installation or edits. Prefer a version-controlled, non-sensitive environment definition for `alz`, Codex and the repository workspace. The local YAML references a missing kit and a temporary read-only secrets directory. Eliminate reliance on that directory in the proposed definition without deleting host data. Review the ARM allow rule against the approved discovery path.

Treat the four stashed ALZ-16 assessments and kit as historical input. Do not restore the kit wholesale or provision Terraform. Select only necessary approved dependencies. Keep credentials, host sessions and private configuration outside the repository and sandbox. Preserve the known working setup until recovery is approved.

**Exit evidence.** Review sanitized configuration, resolved paths, version compatibility, network scope, credential boundaries and rollback instructions. Obtain separate approval for lifecycle operations.

### 4. Demonstrate lifecycle and development readiness

Use an owner-approved isolated recreation procedure with preserved host work and a recovery path. Agree on exact targets, safe fixtures, expected persistence, stop conditions and cleanup before execution. Cover creation, start/resume, inspection, stop, update, recreation, recovery and removal only where evidence is missing. Require explicit authorization for destructive steps. Do not remove the working sandbox as a probe.

**Exit evidence.** Compare expected and observed workspace persistence, guest-only files, installed tools, authentication lifetimes, isolation and allowed network paths. Demonstrate reproducibility from reviewed files without private mounts or manual fixes. Capture Codex availability and authentication, Git visibility and approved Azure CLI capabilities using existing results wherever applicable. Record any lifecycle step left unverified. Obtain owner acceptance before enabling discovery.

### 5. Establish the Azure MCP security boundary

Confirm supported server version, client, transport, installation source and authentication path. The stashed 3.0.3 proposal and proxy REST success establish no MCP readiness. Resolve local credential acquisition without exposing workstation credentials. If a different architecture is needed, stop for design approval. Obtain separate authorization before installation, registration or credential changes.

**Security gate before queries.** Document tenant, approved Management, Connectivity and Development scopes, discovery identity, effective inherited and direct RBAC, tool allowlist, server read-only settings and credential renewal and revocation. Separate discovery from deployment credentials wherever practical. Require explicit review of any exception. Exclude deployment privileges, state access and secret retrieval from discovery. Verify controls from configuration and permission evidence without attempting a write. Stop if privileges are excessive or unclear. No role grants or infrastructure changes are planned.

### 6. Close only missing discovery evidence

After security acceptance and explicit Azure read authorization, map existing evidence to each subscription and supported query. Cover subscriptions, resource groups, resources, virtual networks, subnets, virtual machines, unattached managed disks and costs. Reuse ARM observations for visibility. Establish MCP-specific behavior only where absent. Agree on bounded scope, supported filters and cost period before queries.

**Exit evidence.** Record tool, subscription scope, expected result, actual sanitized outcome and limitations per query. Distinguish empty results from unsupported operations, denied access and failures. Never create resources for coverage or expand permissions automatically. Submit unresolved items and proposed disposition for owner review.

### 7. Consolidate workflow and approval evidence

Use the actual ALZ-16 handoff to show how ChatGPT supplies requirements and decisions, Codex returns repository findings and validation evidence, and the owner approves increments and controls Git. Record the issue key, scope, baseline, report links, authorization limits, unresolved decisions and next permitted activity. Carry forward the ALZ-17 lesson that conditional guidance alone does not authorize work.

**Exit evidence.** Reconcile all 13 rows with source references, responsible actor, approved environment, result and outstanding blockers. Prepare sanitized Jira checkpoint text throughout. Only an explicitly authorized writer may publish it. Capture comment references without duplicating earlier entries. Obtain owner review before final validation.

## Proposed files and dependencies

| Path or component | Proposed treatment |
| --- | --- |
| `sbxenv.yaml`, `.sbx/azure-tools/azure-tools.yaml` | Candidate tracked definition and optional minimal kit, subject to Increment 3 approval. Preserve the temporary original. Confirm installed-version support before selecting paths. |
| Sandbox-managed Codex and Azure MCP settings | Determine supported location and non-secret configuration during assessment. No assumed package pins, credentials, new services or permission grants. |
| `docs/docker-sandbox.md` | Document verified setup, lifecycle, dependencies, isolation, recovery, discovery scope and limitations. |
| `docs/engineering-principles.md`, `docs/project-instructions.md`, `AGENTS.md`, root `README.md` | Update only approved workflow conventions, project-specific settings and status affected by results. Obtain explicit instruction-change approval. Preserve the general template. Review deferred deployment login guidance separately before proposing any edits. |
| `docs/reports/ALZ-16/` | Retain analysis and plan. Propose `implementation-report.md`, `validation-report.md`, `implementation-review.md` and `README.md` index at their respective checkpoints. Preserve prior reports. |

No file removals, Terraform changes, new test framework or standards deviations are proposed. No tracked readiness suite was identified. Use supported configuration validation and scoped operational evidence. Seek approval for additional files, dependencies or automated checks if assessment establishes a need.

## Stages 5–8 and acceptance

1. **Stage 5 — Validation.** Reconcile incremental results against each criterion and check the final change scope, protected files and evidence currency. Record sources, versions, commands actually used, failures, limitations and cleanup. Reuse successful results. Resolve or explicitly disposition gaps with the owner before review.
2. **Stage 6 — Implementation review.** Review the complete diff, preservation evidence, credential handling, least privilege, recovery and compliance with the approved plan. Obtain explicit implementation approval.
3. **Stage 7 — Documentation.** Update approved guidance and report index. Verify changed instructions and references against observed behavior, preserve historical decisions and obtain documentation approval. Identify the approved sources for ChatGPT synchronization.
4. **Stage 8 — Completion.** Supply exact owner Git commands and PR content once conventions and paths are confirmed. Record owner-confirmed staging scope, push, review, merge, synchronization and approved cleanup. Preserve the mixed stash and ALZ-18 work. Confirm ChatGPT source synchronization, authorized Jira results and report links, and explicit owner acceptance before claiming completion.

**Current checkpoint.** Await Stage 3 review. No implementation, tests, environment changes, Azure access, Terraform activity, Git writes or external updates were performed during planning.
