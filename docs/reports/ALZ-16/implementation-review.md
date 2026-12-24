# ALZ-16 implementation review

2026-12-24 · Workflow C · Documentation and evidence review

**The final revised sandbox kit has not undergone a fresh build.** The existing sandbox and the host discovery service have separate evidence. This review consolidates existing results and owner confirmations. No tests, Git operations, sandbox lifecycle actions or live Azure queries were performed.

## Final configuration and cleanup

The root [sbxenv.yaml](../../../sbxenv.yaml) uses schema 1, name `alz`, agent `codex`, repository workspace `.`, four CPUs, `8g` memory and one local kit at `./sandbox/azure-tools`. It declares no temporary secrets mount or automatic ARM network grant. The interim filename in the [implementation history](implementation-report.md) is retired.

The [schema 3 mixin](../../../sandbox/azure-tools/azure-tools.yaml) uses Debian Trixie slim, CA certificates and curl to download Azure CLI 2.94.1 for AMD64, check SHA-256 and extract the package. Cleanup removed the MCP archive, integrity check, extraction, executable link and ICU 76 dependency. Terraform and unzip were already removed. The earlier static checks covered the previous recipe. Editing the recipe left the existing guest and host installation intact.

## Host authentication and regression

The owner confirmed Azure MCP Server 3.0.3 on the host, a dedicated service principal with Reader assignments and a rotation policy. KWallet unlocks KeePassXC for host-side credential retrieval. Codex uses the gateway registration `alz-azure`. The standalone repository launcher was removed. The sandbox does not need discovery credentials.

The owner reported that the Terraform launcher regression passed, including the [Azure - Terraform Konsole profile](../../tutorials/terraform-keepassxc-authentication.md#konsole-profile). The profile starts the private Python launcher on the host. The [ALZ-17 validation](../ALZ-17/validation-report.md) separately records authenticated initialization, locking, release and a non-deploying Development plan against the Management backend. No new backend run is inferred from the launcher regression.

## Read-only discovery

The [MCP validation report](mcp-validation-report.md) records successful `subscription_list`, `group_list` and `group_resource_list` calls. All group queries succeeded. Counts reflect resources visible to the connection, with NetworkWatcherRG counted separately in each subscription.

| Enabled subscription | Resource groups | Resources |
| --- | ---: | ---: |
| Management | 2 | 2 |
| Connectivity | 2 | 4 |
| Development | 3 | 6 |
| **Total (3)** | **7** | **12** |

Direct server lookup, `list_subscriptions` and `resource_list` were unavailable. The inventory includes two virtual networks. It does not establish subnet coverage, dedicated VM or unattached disk queries, cost visibility, or enforcement of read-only access.

## Approval and scope decisions

The [analysis](repository-analysis.md#acceptance-criteria) and [original plan](implementation-plan.md) preserve the 13 Jira criteria. The [implementation report](implementation-report.md) records [approval 10271](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10271) replacing seven proposed increments with three activities. This review uses the resulting configuration, host integration and consolidated evidence. The repository contains a summary of 10271. The full comment and subsequent Jira decisions were unavailable for direct review. No criterion is marked waived.

- **Approved scope reductions.** The owner directed removal of guest MCP and its exclusive dependencies. Host discovery replaces guest installation and registration. Terraform remains host-only under [Decision 016](../../architecture.md#decision-016). ALZ-18 remains deferred under [10269](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10269). None of those excluded activities blocks ALZ-16.
- **Accepted limitations of prior evidence.** ALZ-17 establishes backend access only for the tested deployment. [ALZ-21 closure](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10268) covers the synchronized documentation baseline. Neither approval extends to later changes.
- **Known limitations.** The owner excluded rebuilding and repeat testing from cleanup and review. The revised kit remains unbuilt. The unavailable MCP names did not prevent inventory through the registered tools. No separate acceptance of unresolved ALZ-16 operational limitations is recorded in the available evidence.

## Acceptance assessment

Four criteria have sufficient evidence in their recorded scope. Seven have demonstrated results with unresolved evidence or scope decisions. Two closure requirements remain outstanding. An evidence gap below calls for reconciliation with existing records or an owner decision. It does not prescribe additional tests.

| # | Criterion | Disposition | Evidence and remaining decision |
| --- | --- | --- | --- |
| 1 | Jira capabilities | Evidence gap | [10270](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10270) confirms ChatGPT creation, description edits and comments. Codex reads succeeded. Attribution and outcome of the prior transition remain unresolved. Codex write access is unnecessary. |
| 2 | GitHub capabilities | Evidence gap | PRs #7–10 and ALZ-21 closure demonstrate the owner workflow. The records do not establish required agent repository and PR visibility. Owner-only Git writes remain intentional. |
| 3 | Documentation before assessment | Satisfied | [10244](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10244) records approval of six documents and PR #7 before assessment. |
| 4 | Operational, reproducible sandbox | Evidence gap | [ALZ-21](../ALZ-21/validation-report.md) establishes use and resumption of the earlier guest. The final definition removes temporary inputs. Reproducibility, persistence and isolation of a fresh instance remain unconfirmed. |
| 5 | Read-only Azure MCP | Evidence gap | Host registration, dedicated Reader assignment and the 3/7/12 inventory are evidenced. The record does not establish enforced read-only settings or disposition of the additional discovery categories above. Guest MCP is excluded. |
| 6 | Tool readiness | Evidence gap | Codex and Git were used, [Azure CLI 2.94.1 scoped REST calls](../ALZ-18/credential-injection-review.md) succeeded and host Terraform regression passed. CLI startup in the revised kit shares the limitation in #4. No guest Terraform check applies. |
| 7 | Host authentication and subscription discovery | Satisfied | The owner confirmed separate discovery credentials and successful launcher and Konsole regression. Gateway reads returned all three approved subscriptions. |
| 8 | Scoped host backend | Satisfied | Accepted ALZ-17 initialization, locking and release cover temporary Development with the Management backend. Other roots are outside this result. |
| 9 | Development and Git workflow | Evidence gap | [Project instructions](../../project-instructions.md#jira-and-git-workflow) define handoff, owner Git operations, PR content and synchronization. [AGENTS.md](../../../AGENTS.md) still records exact branch naming and merge strategy as pending. |
| 10 | Approval and security boundaries | Evidence gap | [ALZ-21 review](../ALZ-21/implementation-review.md), owner-directed cleanup and separate host credentials demonstrate approval and credential boundaries. Effective sandbox isolation and discovery restrictions share the gaps in #4 and #5. |
| 11 | Documentation synchronization | Satisfied for approved baseline | 10268 and 10269 confirm synchronization and reconciliation. The README, guide and reports reflect later changes locally. Publication and synchronization of this revision remain unconfirmed. |
| 12 | Jira results | Outstanding | 10244, 10269, 10270 and 10271 record earlier checkpoints. No final Jira entry covering the consolidated findings and limitations is evidenced. An authorized writer owns this step. |
| 13 | Owner acceptance | Outstanding | The owner approved implementation work. Explicit acceptance of ALZ-16 and disposition of the open limitations remain undocumented. |

## Remaining blockers

Reconcile the seven evidence gaps with the full Jira decisions or owner confirmations before claiming those criteria are closed. The shared build and access limitations affect several rows only once. Confirm synchronization of the revised documentation, record final results in Jira and obtain explicit owner acceptance. No repeat execution is part of this review.
