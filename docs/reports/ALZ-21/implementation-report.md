# ALZ-21 implementation report

**Workflow C — Stage 4 · 2026-12-23 · One increment awaiting owner review**

## Result and authority

The owner approved Stages 1–3 and directly authorized the [implementation plan](implementation-plan.md), including the seven edits and this report. The [approved analysis](repository-analysis.md) and [Stage 2 Jira acceptance](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10262) supply the baseline and deferred scope. The [Stage 3 approval](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10263) confirms the instruction edits and limits credential retrieval to operations requiring authentication.

Codex worked in Docker Sandbox `alz` at `/home/stef/Code/AzureLandingZone` in direct workspace mode on `doc/ALZ-21-update-project-documentation`, HEAD `bcddbb1`. The increment used local Python and read-only Git inspection (Git 2.47.3 per the accepted preflight). No dependencies were added.

## Changed files

The tracked diff contains 113 insertions and 76 deletions in seven existing files. The eighth path is the newly authorized report.

| Path | Diff | Implementation result |
| --- | --- | --- |
| [docs/architecture.md](../../architecture.md) | +39 / −27 | Documented subscription placement, spoke associations and peerings, application ownership, logs, SQLite, independent OIDC, bootstrap and state boundaries. Marked Key Vault as planned and distinguished historical decisions from current policy. |
| [docs/docker-sandbox.md](../../docker-sandbox.md) | +17 / −19 | Separated observed capabilities and historical REST evidence from outstanding ALZ-16 checks. Removed sandbox Terraform readiness gates. |
| [docs/engineering-principles.md](../../engineering-principles.md) | +7 / −7 | Assigned Terraform execution and validation to the host. Retained isolation, locking, discovery and deployment controls. |
| [docs/project-instructions.md](../../project-instructions.md) | +2 / −2 | Reconciled the sandbox and host roles within the character limit. |
| [AGENTS.md](../../../AGENTS.md) | +8 / −8 | Updated ALZ validation, security, execution and historical exception wording only. |
| [applications/jobassistant/github-oidc/README.md](../../../applications/jobassistant/github-oidc/README.md) | +1 / −1 | Corrected the rename guidance without changing federation or authentication procedures. |
| [README.md](../../../README.md) | +39 / −12 | Added architecture and state overviews, corrected statuses, distinguished intended directories and updated workflow and references. |
| `docs/reports/ALZ-21/implementation-report.md` | New | This Stage 4 record. |

## Incremental evidence

These results cover the changed documents only. The historical Terraform, Azure, authentication and REST tests were not repeated.

| Criterion | Result | Evidence |
| --- | --- | --- |
| README coverage | Pass, structural review | The heading outline and content cover overview and Objectives, Architecture (including hierarchy and services), Development Landing Zone and JobAssistant, Terraform deployments and state, Repository Structure, Current Status, Technologies and Development Workflow, and Documentation. |
| Infrastructure and state | Pass against approved baseline | Compared the edits to the analysis. Both subnet associations and peering directions, centralized logging, single-instance SQLite and separate OIDC are documented. Eight roots have nine documented keys including separate temporary and permanent Management histories. Vault validation, authorized cleanup and permanent approval remain future work. |
| Jira and repository structure | Pass against accepted evidence and latest approval | ALZ-6 through ALZ-15 and ALZ-17 are Done. ALZ-16 remains In Progress. ALZ-18 is To Do and deferred. ALZ-21 status is dated to analysis. The order is ALZ-21 → ALZ-16 → ALZ-18. Both trees include tutorials and qualify the intended directories. External application CI/CD status remains unverified. |
| Execution and readiness | Pass within scope | Reviewed execution, authentication, backend and sandbox wording in the six central documents. All Terraform commands belong on the host. Only authenticated operations require KeePassXC and KWallet. Codex uses `alz`. References to `alz-17` are historical. The checklist retains isolation, persistence, integration, discovery, credential and acceptance requirements. |
| Historical evidence | Pass against accepted records | Decision 016 retains the temporary Development target and Management backend. The revision was unrecorded. No apply or migration occurred. The sandbox guide limits ARM evidence to scoped reads and Blob evidence to HTTP 200 with zero entries and HTTP 404 for properties. No general access or readiness follows. |
| Decisions and instructions | Pass | Python compared the complete Decision 001–016 block with HEAD and verified numbering and order. Only AGENTS.md lines 2008, 2798–2799, 3735, 3763–3764 and 3766–3767 differed. All are project-specific. General template and owner controls remain intact. Project instructions measured 7,938 Unicode characters including newlines, below 8,000. |
| OIDC | Pass | Compared the one-line change with Decision 011 and the subject in the OIDC root's main.tf. IDs protect against name reuse. Both names remain in the subject and require review after a rename. |
| Markdown and links | Pass for local checks | Python checked 44 relative references, including 10 fragments, balanced fences, table widths and terminal newlines across the seven files. Decision and dynamic injection anchors remain intact. `git diff --check HEAD` passed. The 13 external documentation references (eight Docker and five Microsoft Learn) were unchanged. Live external availability was not tested. |
| Scope and preservation | Pass | Compared `git diff --name-status HEAD`, `git diff --numstat HEAD` and `git --no-optional-locks status --short --untracked-files=all` with the initial snapshot. The two already untracked ALZ-21 reports retained their SHA-256 hashes. The only additional untracked path for this increment is this report. |

The ALZ-16 and ALZ-18 branches remained at `b7d567a` and `bcddbb1` respectively. Stash object `7277d13420b5eca9224c32884525465bed66f811` remained listed. No stash restoration, Git mutation, infrastructure operation, master template edit or historical report update occurred.

## Deviations and outstanding issues

- **Jira access recovered.** The comment request stalled and connector retries returned a closed connection. The fallback Jira REST read returned HTTP 403 pending sandbox approval. Initial edits proceeded under direct owner authorization before the refresh succeeded. After the connector recovered, comment 10263 confirmed scope and clarified authentication. All six central documents now distinguish host execution from credential retrieval. The affected incremental checks were refreshed. No firewall change was needed.
- **Rendering limitation.** Pandoc and the Markdown parser probes were unavailable. A local Python heading outline and source inspection substituted for a full rendered preview. No packages were installed.
- **Scope unchanged.** The owner deferred older deployment README authentication procedures to ALZ-16 and ALZ-18. Current host policy takes precedence. Sandbox acceptance, live infrastructure status and Key Vault deployment remain outside this increment.
- **Owner checkpoint.** Stage 5 has not begun. The report index and earlier records were left untouched under the explicit file limit. Project-source synchronization remains after acceptance and merge.
