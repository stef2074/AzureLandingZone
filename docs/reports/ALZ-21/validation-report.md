# ALZ-21 validation report

**Workflow C — Stage 5 · 2026-12-24 · Awaiting owner review**

All nine [ALZ-21 acceptance criteria](https://sjs-org.atlassian.net/browse/ALZ-21) are satisfied within the approved documentation scope. No blocking discrepancy was found. Full Markdown rendering and live external link availability remain unverified. The temporary sandbox configuration is excluded from the deliverables.

## Authority and evidence

The [Stage 4 acceptance](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10264) authorizes validation and this report only. It supersedes the earlier reports' pending review labels. The [repository analysis](repository-analysis.md) supplies the implementation and Jira evidence. The [implementation plan](implementation-plan.md) defines the checks. The [implementation report](implementation-report.md) records the accepted incremental results reused below.

Validation ran in Docker Sandbox `alz` at `/home/stef/Code/AzureLandingZone`, branch `doc/ALZ-21-update-project-documentation`, HEAD `bcddbb1`. I inspected the current diff against HEAD, reconciled its paths, content and per-file counts with Stage 4, and checked the resumed workspace using read-only Git commands and Jira access. Stage 4 recorded no complete patch fingerprint, so reconciliation relies on the recorded evidence and current text. The current stable Git patch ID is `a6b8becfa7a13b677a744ab21f2e9b32700b573b`.

## Implementation scope

| Tracked document | Added / removed | Current diff inspection |
| --- | --- | --- |
| [README.md](../../../README.md) | 39 / 12 | Architecture, state, status, workflow, links and intended directories align with the approved analysis. |
| [docs/architecture.md](../../architecture.md) | 39 / 27 | Covers both subnet associations and both peering directions, independent hosting and federation, diagnostic logs, SQLite ownership, state separation and planned vault phases. Current policy precedes the unchanged decision records. |
| [docs/docker-sandbox.md](../../docker-sandbox.md) | 17 / 19 | Observed capabilities, historical API checks and pending ALZ-16 work are distinct. No sandbox Terraform prerequisites remain. |
| [docs/engineering-principles.md](../../engineering-principles.md) | 7 / 7 | Host execution applies through initialization, formatting, validation, planning and authorized deployment. Target, locking and approval safeguards remain. |
| [docs/project-instructions.md](../../project-instructions.md) | 2 / 2 | Execution and authentication guidance agrees with the approved operating model. |
| [AGENTS.md](../../../AGENTS.md) | 8 / 8 | Hunks concern only ALZ validation, security, development environment and historical exception settings. |
| [JobAssistant OIDC README](../../../applications/jobassistant/github-oidc/README.md) | 1 / 1 | Only the explanation of repository and owner renames changed. |

The seven paths and **113 additions / 76 deletions** match Stage 4. No change to implementation scope or behavior was identified. The three prior ALZ-21 reports were already untracked. This validation report is the sole Stage 5 addition. No files were staged.

## Resumed sandbox and protected work

The owner reported restoring an empty temporary `/dev/shm/alz-secrets-test` directory and a worktree-only copy of `sbxenv.yaml` to resume the sandbox. The directory is outside the repository. Its state was not independently tested.

- `git status -sbuall` showed `?? sbxenv.yaml`. The index contained no staged changes. The raw worktree blob ID from `git hash-object --no-filters sbxenv.yaml` matched the entry returned by `git ls-tree -r 'stash@{0}^3' -- sbxenv.yaml`. No configuration content was printed.
- **Exclude `sbxenv.yaml` from ALZ-21 staging and commits.** It remains in place for sandbox operation. It is the only additional untracked path since Stage 4 before this report.
- The stash remains listed at `7277d13420b5eca9224c32884525465bed66f811`. ALZ-16 and ALZ-18 feature branches remain at `b7d567a` and `bcddbb1` respectively. No stash or branch operation was performed.

## Acceptance criteria

| Jira criterion | Result | Basis |
| --- | --- | --- |
| 1. README deliverables and file-specific corrections | Pass | The introduction and Objectives cover purpose. Architecture covers topology, hierarchy, subscription placement and implemented services. Development Landing Zone and JobAssistant and Terraform deployments and state cover workloads and independent roots. Repository Structure, Current Status, Technologies, Development Workflow and Documentation complete the ten items. The table above accounts for all seven documents. |
| 2. Evidence and status distinctions | Pass | Eight roots have nine documented state keys across the two Management phases. Key names do not prove blob existence. Bootstrap is complete. Key Vault remains planned, subject to temporary validation, accepted cleanup and separate permanent approval. Live routing and external application CI/CD remain unverified. |
| 3. Structure, Jira and links | Pass within local scope | Both trees retain tutorials and identify intended directories. ALZ-1–5 remain separate from completed ALZ-6–15. ALZ-21's Jira status is qualified by the analysis date. Stage 4 resolved all 44 relative references including 10 heading fragments. The 13 unchanged external links were outside live verification. |
| 4. Protected work, decisions and authority | Pass | The current diff and resumed-workspace checks above support preservation. Stage 4 compared Decisions 001–016 with HEAD. The new context sits outside those records. No general template, historical report, tutorial, state or infrastructure edit appears in the diff. Owner-only Git and deployment approvals remain. |
| 5. Operating model, readiness and order | Pass | The six central documents assign Terraform exclusively to the host. KeePassXC and KWallet apply only when authentication is required. Codex uses `alz`. No sandbox Terraform login, provider or backend readiness gate remains. ALZ-17 is Done, ALZ-16 In Progress and ALZ-18 To Do and deferred. The order is ALZ-21 → ALZ-16 → ALZ-18. |
| 6. Historical evidence | Pass | Retired `alz-17` references describe past authorization. Decision 016 retains the owner's temporary Development verification with the Management backend, without apply or migration. The tested revision was unrecorded. ARM reads, Blob listing HTTP 200 with zero entries and properties HTTP 404 establish only historical observations. |
| 7. OIDC rename | Pass | The revised sentence agrees with Decision 011 and the accepted Terraform subject comparison. IDs protect against name reuse. Names remain in the subject and a rename may require updating the credential. No federation code changed. |
| 8. Conventions and unrelated changes | Pass | Reused Stage 4 results for balanced fences, table structure, final newlines, whitespace and 7,938 characters against the 8,000 limit. The current diff retains the approved instruction boundaries. No new dependency or unrelated cleanup appeared. |
| 9. Changed-file list and owner review | Pass for scope verification | The seven tracked files, four separately authorized reports including this one, and excluded sandbox configuration are accounted for. Results are presented for owner acceptance. |

## Limitations and outstanding findings

- Stage 4 used source and heading inspection because a full Markdown renderer was unavailable. The 13 external targets comprise eight Docker and five Microsoft Learn links. No availability claim is made.
- The [Stage 2 decision](https://sjs-org.atlassian.net/browse/ALZ-21?focusedCommentId=10262) defers older deployment README authentication procedures to ALZ-16 and ALZ-18. Current central policy takes precedence. Resuming the sandbox grants no operational acceptance or deployment authority.
- Completed tests were not repeated. No Terraform or Azure commands, state-changing Git operations, implementation edits or historical report updates occurred. No report index was created under the single-file authorization.

**Checkpoint:** Stage 5 results await owner review. Stage 6 has not begun.
