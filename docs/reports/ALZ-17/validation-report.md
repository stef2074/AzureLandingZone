# ALZ-17 validation report

**Workflow C · Stages 4–5 · Increments 1–3 and final validation accepted**

The final assessment below supersedes interim checkpoint statuses.

## Increment 1 scope

The [approved plan](implementation-plan.md) limits this increment to its scope revision, six core documents, the [report index](README.md) and this report. The tutorial, deployment README changes and implementation report remain outside this increment.

## Evidence and method

Codex reviewed the working files in `alz-17` using Python 3.14.11 and shell inspection. The owner supplied the branch and baseline recorded in the plan. Parent Git metadata is intentionally unavailable. The comparison uses the working files immediately before editing, so existing changes are included in the baseline. It cannot establish Git staging or remote status.

From the repository root, the following read-only inventory supplied SHA-256 comparisons before and after editing. Only the Git pointer was excluded. The baseline was retained in memory.

```sh
find . -type f ! -name .git -print0 | sort -z | xargs -0 sha256sum
```

## Initial increment checks

| Check | Result and evidence |
| --- | --- |
| Scope | Passed. Of 92 baseline files, 85 retained identical hashes. Seven existing Markdown files changed and two reports were added. No files removed. The accepted analysis, ALZ-18 records, deployment READMEs, Terraform, backend examples and lock files remain unchanged. No launcher, YAML or tutorial files were created or changed. |
| Instruction boundaries | Passed. Section comparison limited AGENTS.md edits to project-specific validation, security, documentation and exception sections. The general template remains unchanged. Project instructions initially contained 7,949 characters against an 8,000-character limit. |
| Architecture and guidance | Passed. Decisions 001 through 016 appear once in order. [Decision 016](../../architecture.md#decision-016) separates Development Contributor from container-level Storage Blob Data Contributor. The local session flags agree with owner evidence. Centralized Key Vault, managed identity and workload identity federation remain in place. |
| Environments | Passed. All six documents distinguish documentation in `alz-17` from standard development in `alz`. ALZ-16 remains pending. The owner exception ends at the temporary Development plan. No general fallback, deployment authority or sandbox Azure access follows. |
| Tutorial scope | Passed. The instructions and engineering principles establish `docs/tutorials/`. The plan covers only the final Python workflow, YAML, Konsole, KeePassXC, KWallet and the Entra identity. Interactive unlock is explicit. Applicable configuration and validation commands remain in scope for later documentation. |
| Reporting | Passed. The index lists the accepted analysis, approved plan and current review status in reading order. ALZ-17 remains in progress. |
| Markdown | Passed. Python checked 35 relative links including 7 heading fragments across nine files, table column counts, balanced fences, trailing whitespace and final newlines. External URLs were not queried. |
| Security | Passed within review scope. Reviewed credential handling and checked for literal client secret assignments, private key headers and UUIDs. No credentials were added. Credential names and session switches are distinct from secret values. This review does not audit the workstation. |

## Approval sequence and correction review

Codex treated the conditional scope approval and direction to proceed as sufficient to start Increment 1. Work began prematurely, before the owner explicitly approved the revised plan as written. The owner subsequently approved the repository analysis and revised plan and passed Increment 1 with minor corrections. The existing changes were preserved. The dates on the analysis and plan identify the documents, not the later approval.

Repeated checks passed across the six core documents and four reports.

- The Technologies list includes Python, YAML, KeePassXC and KWallet. The only AGENTS.md correction defines lowercase, hyphen-separated Markdown filenames in project-specific documentation settings. The master template remains unchanged.
- Project instructions explicitly require approved authentication mechanisms and contain 7,984 characters, within the 8,000-character limit.
- All 64 relative links, including seven heading fragments, resolved. The Markdown, security pattern, decision numbering and environment checks passed. The index and reports distinguish subsequent approval from the initial start.
- Compared with the pre-correction inventory, only the three requested project documents and four ALZ-17 reports changed. No files were added or removed.

The owner accepted the corrections and Increment 1, then authorized Increment 2.

## Owner evidence and limitations

The owner verified Python and KWallet authentication, initialization, validation, remote locking and release, and credential isolation after exit. With AzureRM 4.81.0 in `platform/management`, the owner reported that `terraform plan -input=false` proposed one resource group in eastus2, zero changes and zero destructions. No apply or state migration occurred. The tested revision was not supplied. The current checkout contains an empty Management foundation, so the recorded plan is specific to the owner's tested configuration.

Codex ran no Terraform, Azure or state-changing Git commands. Local success does not verify sandbox authentication, current cloud state or live OIDC operation. Synology backup and recovery verification remains deferred. At this checkpoint, final validation and acceptance were pending.

## Increment 2 — Tutorial and deployment guidance

**Status** — The owner reviewed all eight deployment READMEs and passed Increment 2 with minor corrections. The owner subsequently accepted the corrections and Increment 2 and authorized Increment 3.

### Evidence and limits

The owner supplied the final Python launcher layout, YAML, workstation procedures, Konsole settings and validation commands. These details supplement the approved plan. The tutorial records the owner's successful workstation checks listed above. Codex inspected documentation and configuration examples in `alz-17` only. The launcher and the tested resource configuration are outside this checkout. No launcher, credential command, Terraform or Azure operation was executed. There was no live check of KWallet, interactive unlock, Konsole, identity permissions, state or OIDC.

| Check | Result |
| --- | --- |
| Launcher and configuration | Passed. Compared the private directory layout, dependencies, entry point, optional configuration selection and absence of a deployment menu with the owner's specification. The fenced YAML matches the supplied example exactly, including indentation and identifier placeholders. PyYAML was unavailable here. This was a text comparison, with no parser or launcher test. |
| Credential handling | Passed. Checked database settings, entry mapping, permissions, retained KDE provider, interactive storage and the complete lookup pipeline. The example sends the password through a pipe. It contains no standalone password lookup. Explicit interactive unlock, same-user risk and child-process inheritance are documented. |
| Session and Konsole | Passed. Matched all eight ARM settings against the plan and reviewed conflict checks, profile and RC suppression, profile fields, ANSI colors, exit and parent-shell name checks. Visual cues and a clean parent environment provide limited evidence only. |
| Identity and lifecycle | Passed. Reviewed both RBAC scopes, secret name, expiry, planned rotation and shared-container risk. No secret values supplied. Synology backup and independent recovery remain deferred. No credential cleanup or rotation is claimed. |
| State and validation | Passed for documentation. The Management provider selects the target variable, the backend example specifies Management and the temporary key, and the lock file selects AzureRM 4.81.0. The empty main.tf cannot substantiate the owner's one-add result. The tutorial attributes the commands, counts and proposed resource to the owner without promising replay. |
| Scope and readiness | Passed. The owner exception excludes permanent Management and deployment. ALZ-16 remains pending. Existing Azure CLI, centralized Key Vault, managed identity and workload federation guidance remains applicable. |

### Deployment README review

All eight READMEs link to the tutorial. Only Platform Management describes the tested pairing. The other seven identify why their operator requirements differ.

| Deployment | Guidance checked |
| --- | --- |
| Bootstrap | Management backend provisioning requires resource permissions beyond Blob access. |
| Management groups | Management group authority and subscription placement are separate from Development access. |
| Platform Connectivity | Networking requires Connectivity permissions. |
| Platform Management | Temporary Development uses the Management container and temporary key. Permanent deployment, role assignments and ALZ-18 gates remain separate. |
| Platform Monitoring | Management, Connectivity and Development permissions remain necessary. |
| Development landing zone | Cross-subscription peering requires Connectivity hub authority. |
| JobAssistant Development | The Management workspace read requires separate access. |
| JobAssistant GitHub OIDC | Operator provisioning requires Entra and role assignment permissions. The federated job identity remains separate. |

### Static checks

Using the same inventory method as Increment 1, compared 94 existing files with 95 after editing. Thirteen Markdown files changed and one tutorial was added. No files were removed. Changes cover the eight deployment READMEs, project README, architecture, engineering principles, report index, validation report and tutorial. The accepted plan, analysis, ALZ-18 reports and all non-documentation files retained their hashes.

Python checks covered 19 Markdown files, including the six core documents and four reports. All 84 relative links resolved, including eight heading fragments. Checked table widths, code fences, final newlines, whitespace, tutorial references, instruction length and decision order. The monitoring README now ends with a newline. Compared deployment guidance against the pre-edit text, including all six Azure CLI login commands. Repeated the credential pattern checks and reviewed the tutorial examples for exposure. External links and live services were not queried.

### Increment 2 correction checks

Reviewed the correction text against the owner-provided requirements and the approved plan. No shell commands, provisioning operations, credential retrieval, launcher invocation or Terraform or Azure operations were performed.

| Check | Correction result |
| --- | --- |
| Provisioning | Passed text review. The checklist distinguishes application registration, tenant-local principal creation, client ID, principal object ID and secret value. Development Contributor ends at the subscription. Management Storage Blob Data Contributor ends at the tfstate container under the default Blob service. Placeholder paths contain no private IDs. The expiration and planned rotation match the plan. |
| Session restrictions | Passed. All five inherited setting groups are present with rejection before credential retrieval. The alternative YAML example uses the Python entry point and --config with an illustrative path. It was not executed. |
| Navigation and monitoring | Passed. The root tree lists tutorials under docs. Monitoring requires an authenticated Azure CLI session with an appropriately authorized identity and retains the existing tutorial destination. |
| Formatting and disclosure | In-memory checks of the correction text found consistent table widths, paired code fences, no trailing whitespace, no new link targets and no apparent credential values. |
| Scope | Direct edits targeted only the tutorial, root README, monitoring README and this report. The other seven deployment READMEs, infrastructure and ALZ-18 reports were outside the edits. |

The earlier full-worktree hash and link counts apply to the pre-correction review. Under the no-command instruction, validation covered the edits in memory without repeating the filesystem inventory or repository-wide link scan. At this checkpoint, final documentation acceptance was pending.

## Increment 3 — Final documentation validation

The owner authorized final validation and both final records together. The [implementation report](implementation-report.md) maps requirements to results. Earlier counts describe the files at each checkpoint.

### Final static results

Codex used the repository root in `alz-17` with Python 3.14.11. Shell inspection and the in-memory Python checks returned zero. The initial run covered 19 Markdown files and 84 links. The final run included the new report.

| Check | Result and basis |
| --- | --- |
| Navigation and formatting | Passed. 20 documents across the six core files, tutorial, eight deployment READMEs and five ALZ-17 records. 90 relative links resolved, including 9 heading fragments. Checked table column counts, paired fences, line endings, final newlines, trailing whitespace and conflict markers. External URLs were excluded. |
| Instructions and architecture | Passed for current content. Project instructions contain 7,984 characters including newlines. Decision headings run from 001 through 016 exactly once. The local exception, tutorial location and credential rules appear in project-specific AGENTS.md sections. The earlier template comparison is recorded above. Independent baseline comparison remains blocked here. |
| Tutorial | Passed against the approved evidence and accepted Increment 2 comparison. Rechecked the two role scopes, database parameters, explicit unlock choices, Python and YAML selection, Konsole, five inherited-setting exclusions, eight ARM inputs, expiry, rotation and owner results. Private launcher files and the original workstation transcript were unavailable for independent comparison. |
| Deployment guidance | Passed. All eight backend example directories have a README linking to the tutorial. Six Azure CLI login references remain. The deployment distinctions in the Increment 2 table still hold. Management main.tf is empty, providers.tf selects the target variable, backend.tf.example separates Management and the temporary key, and the lock selects AzureRM 4.81.0. JobAssistant retains its GitHub issuer, token exchange audience and environment subject in main.tf. |
| Security and readiness | Passed within static scope. Reviewed examples and checked for private key headers, UUIDs, password, client secret, account key, signed URL and token patterns. No apparent credential values or unintended sensitive disclosures found. Names and operational metadata are documented. This cannot establish absence of every possible secret. Owner workstation results and proxy-assisted REST observations leave ALZ-16 pending. |
| Increment 3 preservation | Passed by repeating the SHA-256 inventory above. Of 95 existing files, only the index and validation report changed. The implementation report was added. No removals. AGENTS.md, all ten ALZ-18 files, Terraform sources, lock files, backend examples and OIDC configuration retained identical hashes. |

### Sandbox limitation and original host verification procedure

`git status --short --branch` exited 128 because the worktree points to unavailable parent Git metadata. No repair was attempted. The increment inventories establish local edit boundaries. Full comparison with the owner-confirmed starting commit is **blocked in the sandbox**.

From the ALZ-17 worktree root on the host, the following read-only checks were recommended before acceptance.

```sh
git status --short --branch --untracked-files=all
git diff --name-status aa30caa --
git diff --check aa30caa --
git diff aa30caa -- AGENTS.md
git diff --exit-code aa30caa -- docs/reports/ALZ-18 '*.tf' '*.tf.example' '*.tfvars*' '*.hcl' applications/jobassistant/github-oidc/main.tf
```

Confirm the expected branch and documentation-only scope, including untracked reports. Review AGENTS.md against the four project-specific sections identified above. Expect no whitespace diagnostics and no protected-file differences. Review unexpected changes before staging. The owner retains Git control.

### Owner-confirmed host results and final acceptance

**Passed.** The owner verified the correct branch, `docs/ALZ-17-document-terraform-authentication`, and exactly 14 modified and 6 new Markdown files. Against `aa30caa`, the 14 tracked files accounted for 99 insertions and 20 deletions. Git reported no whitespace errors. AGENTS.md edits were confined to the four approved project-specific sections, preserving the master template. Protected Terraform files and ALZ-18 reports were unchanged.

These owner-reported results resolve the baseline comparison for acceptance. The counts describe the reviewed worktree before this status update. Parent Git metadata remains unavailable in `alz-17`.

The owner accepted Increment 3 and the full ALZ-17 implementation, documentation and validation. Git integration, project source synchronization and Jira closure remain pending.
