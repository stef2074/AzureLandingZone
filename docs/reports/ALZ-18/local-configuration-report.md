# ALZ-18 — Local configuration preparation

**Current status** — Increment 2B local checks passed. Owner review pending. See [§10](#10-consolidated-checkpoint). Sections 1–9 preserve earlier findings.

**Previous handoff** — **Status** — Workflow C, Stage 4. The project owner approved Increment 2A and authorized Increment 2B local population and necessary read-only Azure queries. Population is blocked pending verification. See §6.

**Increment 2A record** — Sections 1–5 describe the original preparation and its outstanding items at handoff.

Both local files match the approved Temporary Development templates byte for byte. The configuration pairs a Development deployment with independent Management state. Six placeholders remain. The actual Azure targets and backend have yet to be verified.

## 1. Scope and environment

The owner authorized the local preparation portion of [implementation plan §13, step 2](implementation-plan.md). Workflow C applies because this increment creates the local configuration used by the [Management root](../../../platform/management/README.md). The [foundation review](terraform-foundation-review.md) records the template review and corrections.

| Check | Verified result |
|---|---|
| Execution environment | Dedicated Docker Sandbox `alz`, direct workspace mode |
| Repository | `/home/stef/Code/AzureLandingZone` |
| Branch | `feature/ALZ-17-deploy-centralized-key-vault` |
| HEAD | `7e93d60` |
| Git | 2.47.3 |
| Working tree before and after preparation | No tracked changes or staged changes. Existing untracked entries were `docs/reports/ALZ-16/` and `sbxenv.yaml`. Both and `.sbx/` were preserved. |

The review also covered [agent instructions](../../../AGENTS.md), [project instructions](../../project-instructions.md), [engineering principles](../../engineering-principles.md), [architecture](../../architecture.md) and [sandbox guidance](../../docker-sandbox.md).

## 2. File preparation and verification

In `platform/management/`, both destinations were absent, including symbolic links. Git ignore checks passed before creation. Shell overwrite protection and a restrictive file creation mask prevented replacement and limited access to the owner.

| Local file | Source | Ignore rule | Mode | Comparison |
|---|---|---|---|---|
| `backend.tf` | [backend.tf.example](../../../platform/management/backend.tf.example) | `.gitignore` line 16, `backend.tf` | `0600` | Identical |
| `terraform.tfvars` | [terraform.tfvars.example](../../../platform/management/terraform.tfvars.example) | `.gitignore` line 9, `*.tfvars` | `0600` | Identical |

- `cmp` confirmed both copies matched their reviewed templates. Content inspection found no credentials, actual private identifiers, public client addresses or secret values.
- `stat` confirmed both files and their permissions. `git check-ignore -v` identified the rules above. Git status with ignored files included marked both paths `!!`.
- `git diff --exit-code --quiet` and `git diff --cached --exit-code --quiet` both passed. The file comparisons, permissions, ignore rules, branch and HEAD were rechecked before writing this report.

## 3. Temporary Development configuration

Static comparison against plan §12 and the Management README confirmed every temporary setting. The Development-specific key keeps temporary state separate from permanent Management state.

| Setting | Verified local value |
|---|---|
| Deployment target | Development subscription placeholder |
| Backend | AzureRM, Management subscription and bootstrap storage placeholders |
| Container | `tfstate` |
| State key | `platform-management-development.tfstate` |
| Resource group / vault | `rg-security-test` / `kv-alz-test` |
| Region / SKU | `eastus2` / `standard` |
| Azure RBAC / owner role | Enabled / Key Vault Secrets Officer, owner principal pending |
| Soft-delete retention / purge protection | 7 days / disabled |
| Public network access | Enabled |
| Firewall default action / bypass | `Deny` / `None` |
| IP rules / subnet IDs | Public IPv4 placeholder with `/32` / empty list |

## 4. Remaining owner input

Verify and supply these values privately in the ignored files. Keep credentials outside both files.

| File | Placeholder | Required verification |
|---|---|---|
| `backend.tf` | `<MANAGEMENT_SUBSCRIPTION_ID>` | Management subscription hosting the backend |
| `backend.tf` | `<AZURE_RESOURCE_GROUP_NAME>` | Bootstrap storage resource group |
| `backend.tf` | `<AZURE_STORAGE_ACCOUNT_NAME>` | Bootstrap storage account |
| `terraform.tfvars` | `<DEVELOPMENT_SUBSCRIPTION_ID>` | Temporary Development subscription |
| `terraform.tfvars` | `<OWNER_PRINCIPAL_ID>` | Owner's Microsoft Entra object ID |
| `terraform.tfvars` | `<APPROVED_PUBLIC_IPV4>` | Unique approved public egress addresses for each client, one `/32` rule per address |

## 5. Outstanding dependencies and approval boundaries

1. Obtain owner review and approval of Increment 2A. Complete private input verification and recheck the full phase pairing before initialization.
2. Confirm applicable ALZ-16 readiness evidence, tooling, provider download access, external authentication, tenant, identities and effective permissions.
3. Under separate authorization, verify the default workspace, local overrides and cached state settings, Management storage and container, backend access, state ownership, blob history, leases and competing sessions. Preserve locking and separate state histories.
4. Obtain explicit authorization for initialization and provider downloads, then review the selected provider, schema and lock file before authorized validation and planning. Deployment prerequisites include provider registration, policy, resource ownership, vault name availability, deleted vault inventory, role assignment rights and cost approval.

**Plan deviations** — None. The owner limited Increment 2A to local preparation. Private input population and initialization remain pending under plan §13. An initial documentation line count used shell brace expansion unsupported by the active shell. Repeating it with explicit paths succeeded and all required references were available.

No Terraform commands, Azure authentication, remote state access, state-changing Git operations or Jira updates occurred. No infrastructure or runtime behavior was validated. This report is the only additional repository file prepared for review. It remains unstaged and uncommitted.

## 6. Increment 2B — Local configuration population

The workspace, branch, HEAD and Git version matched §1. The existing untracked report, ALZ-16 directory and sandbox configuration were present. Git reported no tracked or staged differences. An initial documentation line count failed because the shell did not expand braces. Explicit paths worked for the reference review.

### Verification and blockers

- The ALZ-16 assessment (local-only `docs/reports/ALZ-16/ALZ-16-terraform-credential-assessment.md`) records owner-verified host injection for ARM and Storage. The reviewed material does not specify the established ARM request marker. The sandbox configuration permits the ARM destination but does not establish the request format. No Azure request was attempted pending confirmation of the existing client and non-secret marker.
- Both subscription IDs and their tenant relationship remain unverified. Confirm that Management contains resource group `<bootstrap-resource-group>`, storage account `<storage-account>` and container `tfstate` using ARM metadata only. The container name is already configured.
- Matching the owner to a user in the target tenant requires independent identity evidence. The authenticated caller alone cannot establish ownership. ALZ-16 provides no evidence of Microsoft Graph access.
- Verify public IPv4 egress separately for the sandbox secret operations and the owner workstation retrieval path, accounting for proxies, VPNs and NAT. Owner confirmation is pending. Use one rule per unique approved address with a /32 prefix.
- All six placeholders in §4 remain. Byte comparisons against both examples confirmed the settings in §3, including the Development state key and intended Management backend pairing. Actual Azure pairing remains unverified. Neither file contains credentials or secret values. File metadata and Git ignore, index and status checks confirmed both are regular files with mode `0600`, ignored and untracked.

### Execution boundary

No plan deviations. Only this report changed during the review. No authentication experiments, credential transfers, Terraform commands, remote state access, Azure changes, Git writes or Jira updates occurred.

REST header injection alone does not establish supported Terraform authentication. Confirm the AzureRM provider identity and Management backend authentication separately, including effective permissions. Complete the remaining §5 preflight and obtain separate authorization for backend access, initialization and provider downloads before proceeding.

## 7. Increment 2B resumption

Workflow C, Stage 4 continued in sandbox `alz` using the §1 branch, HEAD and Git version. The owner restored both registrations. See the [credential review](credential-injection-review.md#increment-2b-resumption) for the verified request. An initial local report search used unsupported shell brace expansion. Explicit paths succeeded. All Azure requests succeeded.

| ARM GET | API version | Verified evidence |
|---|---|---|
| [Subscriptions](https://learn.microsoft.com/en-us/rest/api/resources/subscriptions/list) | 2022-12-01 | Management, Development and Connectivity were enabled with three distinct subscription IDs and one shared tenant. |
| [Resource group](https://learn.microsoft.com/en-us/rest/api/resources/resource-groups/get) | 2022-09-01 | Management contained `<bootstrap-resource-group>`. |
| [Storage account](https://learn.microsoft.com/en-us/rest/api/storagerp/storage-accounts/get-properties) | 2023-05-01 | The group contained `<storage-account>`. |
| [Container](https://learn.microsoft.com/en-us/rest/api/storagerp/blob-containers/get) | 2023-05-01 | The account's default Blob service contained `tfstate` in ARM metadata. |

After listing names and states, a second subscription read projected `value[].{n:displayName,s:subscriptionId,t:tenantId,e:state}` for private comparison. Each scoped GET projected `{i:id,n:name}` and checked the full returned resource path and name. No identifiers were printed by these comparisons.

Both ignored files initially matched their examples. Populated the Management subscription, group and account in `backend.tf` and the Development target in `terraform.tfvars`. Readback matched the examples with only those four substitutions. The Development key and §3 settings remain intact. Both files remain regular, mode `0600`, ignored under the §2 rules and outside the index. Git status showed no tracked or staged changes.

### Owner review required

- Independently verify the owner's Entra user object ID in the shared tenant before replacing `<OWNER_PRINCIPAL_ID>`. No caller identity was inferred.
- Confirm the public egress IPv4 addresses for sandbox operations and workstation retrieval before replacing `<APPROVED_PUBLIC_IPV4>`. Retain one /32 per distinct approved address.
- The §5 backend, permissions and initialization gates remain open. Container metadata proves neither data access nor state ownership. No Terraform, remote state access, Azure changes, credential registration, Git writes or Jira updates occurred.

## 8. Increment 2B completion review

Workflow C, Stage 4 continues under the owner's acceptance of §7 and approval of the remaining configuration and documentation work. The active Codex session in the direct workspace matched §1, including Git version. The initial tree also contained both untracked Increment 2B reports. Reviewed the project guidance, Management templates, [plan](implementation-plan.md) and both reports. The [credential review](credential-injection-review.md#increment-2b-decision-and-review), [architecture](../../architecture.md) and [sandbox procedure](../../docker-sandbox.md#dynamic-host-credential-injection) now record the fallback decision, with exact owner-supplied registration history, ARM syntax and unexecuted removal instructions in the credential review and sandbox procedure.

### Private owner checks on the owner host

Use a private Bash session in any directory with tracing disabled. Keep results out of reports, screenshots and shared logs. These are owner instructions for the two outstanding inputs. No host commands were executed by Codex.

1. Identify the owner's exact user principal name (UPN) independently from the shared tenant's directory record. With the existing authorized host Azure CLI session, compare the active tenant privately with the shared tenant established in §7. Stop on mismatch. The account display is a context check only.

```sh
az account show --query tenantId --output tsv
```

2. If existing Microsoft Graph access permits, look up that specific user. Compare the returned UPN and display name with the independently identified owner and confirm the user object ID in that tenant. For guests use the resource tenant's UPN and local object ID. Never infer ownership from the signed-in account or a display name alone.

```sh
read -r -p 'Owner UPN in the shared tenant: ' OWNER_UPN
az ad user show --id "${OWNER_UPN:?Owner UPN required}" --query '{upn:userPrincipalName,name:displayName,objectId:id}' --output json
```

The sandbox bindings do not cover Graph. If the existing session cannot read the user, stop and obtain an owner-verified directory record through existing access. Do not add scopes, logins or bindings. See Microsoft's Azure CLI 2.94.1 [user examples](https://github.com/Azure/azure-cli/blob/azure-cli-2.94.1/src/azure-cli/azure/cli/command_modules/role/_help.py), [lookup implementation](https://github.com/Azure/azure-cli/blob/azure-cli-2.94.1/src/azure-cli/azure/cli/command_modules/role/custom.py) and [account reference source](https://github.com/Azure/azure-cli/blob/azure-cli-2.94.1/src/azure-cli/azure/cli/command_modules/profile/_help.py).

3. From the approved host retrieval network, if already permitted, check the public IPv4 seen by [ipify](https://github.com/rdegges/python-ipify/blob/master/ipify/settings.py) with [curl IPv4 resolution](https://github.com/curl/curl/blob/master/docs/cmdline-opts/ipv4.md).

```sh
curl --ipv4 --fail --silent --show-error --max-time 10 https://api.ipify.org
```

The sandbox request to the same endpoint returned an approval notice, no address. Do not assume common egress. Use existing outbound proxy, VPN or NAT routing records to confirm the public source for each client's intended vault destination, including any destination-specific routing. An echo service observes its own route only. If evidence is unavailable, leave the firewall input pending. Recheck before use under plan §10.

4. Privately confirm the canonical nonzero owner GUID and the approved globally routable IPv4 for each path before population. Use one /32 per distinct approved address, sharing a rule only for verified identical egress. Both placeholders remain unchanged pending confirmation.

### Verification and limits

- Local template comparisons matched exactly after accounting for the four §7 substitutions. The two subscription IDs remain distinct. The Development deployment retains its Development key on the Management backend. This relies on accepted §7 evidence for subscription names. No live recheck. An initial comparison pattern expected an extra space before the assignment operator. Correcting the checker allowed both comparisons to pass.
- Before and after byte digests matched for both local files. Regular file checks, mode 0600, `git check-ignore -v`, `git ls-files` and `git status --ignored --short platform/management` confirmed §2 protections. No local values were written.
- `git status -sb`, `git diff --stat`, `git diff --check` and `git diff --cached --check` showed only the two intended tracked documentation edits, no staged changes or whitespace errors. Both reports remain untracked and were checked separately for whitespace, code fences and sensitive literals. Historical findings remain. No new credentials, secret values or unrelated edits.
- Sandbox policy requested approval for learn.microsoft.com, curl.se, www.ipify.org and api.ipify.org on port 443. The host owner can inspect pending requests with `sbx policy approval ls` and `sbx policy approval inspect <approval-id>` for sandbox `alz`. No network expansion requested. Some alternate source URLs returned 404. Official Docker references and the linked upstream CLI and client sources were accessible. Microsoft Learn pages were not revalidated.
- No repeated authentication tests, Terraform commands, state access, registration or removal, Azure changes, deployment, Git writes or Jira updates. The §5 dependencies and separate authorizations remain open. Awaiting owner inputs and review.

## 9. Final local verification

Workflow C, Stage 4, Increment 2B. The owner confirmed independent verification of the Entra object ID and host public IPv4. The active session used the dedicated direct sandbox and repository in §1 with the same branch, HEAD and Git version. Local checks ran as the file owner with Python 3.14.11. Only the two requested reports were written.

| Check | Result |
|---|---|
| Placeholders and preservation | Zero unresolved placeholders in either file. The backend matched its example after the three §7 substitutions. The variables file matched after its three substitutions and normalization of spacing before assignment operators. The initial strict comparison detected that spacing difference. All fixed settings in §3 match the temporary column of plan §12. Both local files remained byte-for-byte unchanged during verification. |
| Owner | Canonical nonzero hexadecimal GUID in 8-4-4-4-12 form. Identity confirmation comes from the owner. |
| Firewall | One canonical dotted-decimal IPv4 with an explicit /32 prefix. Python IPv4Address classified it as global, outside multicast and reserved space. No duplicate rules. The owner-verified host path is the basis for comparison. |
| Phase pairing | providers.tf selects the target subscription variable. Both subscription GUIDs are valid and distinct. The Management group and account match §7, with the container and Development-specific key in §3. Subscription attribution relies on accepted §7 evidence. No live lookup or independent private ID baseline was available for a fresh mapping check. |
| Local protection | stat confirmed two regular files owned by the executing user with mode 0600. git check-ignore -v confirmed the §2 rules. git ls-files showed neither path and git status --ignored --short marked both ignored. |

### Sandbox egress remains unresolved

The IPv4-only HTTPS GET to api.ipify.org on port 443 with curl 8.14.1 returned HTTP 403 with “Approval required for api.ipify.org”. No public address was returned. The sandbox configuration and reviewed records provide no matching public NAT or proxy route evidence for both clients. Shared egress is unknown. Keep the firewall unchanged.

Under the sandbox network instructions, the owner can review the pending request on the host for sandbox `alz` and destination `api.ipify.org:443`. Only if separately authorized, select the option permitting that request. Substitute the actual approval ID and an option ID listed by the daemon.

```sh
sbx policy approval ls
sbx policy approval inspect <approval-id>
sbx policy approval respond <approval-id> --option <option-id>
```

No approval was granted or policy changed by this review. After approval, compare the returned IPv4 privately with the configured host address. An echo result applies only to that route. Confirm both intended vault routes using proxy, NAT or VPN evidence under plan §10 before relying on one rule. Distinct egress requires separate owner-approved /32 rules.

### Repository review

Read-only status and diff inspection found only the two tracked documentation edits captured in [the complete diff](documentation-review.md), with nothing staged. Existing untracked ALZ-16 reports, credential review, local report and sbxenv.yaml were preserved apart from this requested report update. Both reports remain untracked. Working-tree and cached Git whitespace checks passed. The diff retains Git context prefixes on blank lines for exact reproduction.

No Terraform, authentication retests, remote state access, Azure changes, credential operations, Git writes or Jira updates occurred. The §5 execution gates remain open. Awaiting project owner review.

## 10. Consolidated checkpoint

Workflow C, Stage 4. The dedicated direct sandbox, repository, branch, HEAD and Git version matched §1. The active session used Python 3.14.11 and curl 8.14.1. Historical host and backend names are masked for privacy.

- The approved `curl --ipv4 --fail --silent --show-error --max-time 10 https://api.ipify.org` exited successfully. Python parsed the response privately as a global IPv4 address equal to the owner-verified host address in the sole /32 rule. This resolves the §9 echo check. No firewall or permission changes were needed.
- Before deployment, verify DNS, HTTPS and effective proxy, VPN or NAT egress for both intended Key Vault clients under plan §10. The echo service cannot establish the vault route. Recheck before testing and seek owner approval for any allowlist change.
- Both owner-owned regular files retained mode 0600. `git check-ignore -v` confirmed the §2 rules, `git ls-files` returned neither file and ignored status showed both as `!!`.
- In-memory substitution of the six populated inputs reproduced both local files exactly from the Temporary Development examples. All fixed settings match §3. The three GUIDs were well formed and distinct. The provider selects the target subscription variable. The Development target and independent Management backend rely on accepted §7–9 evidence for attribution.
- The §5 readiness, state, authorization and deployment gates remain open. No Terraform, remote state, authentication retest, Azure change, registration change, Git write or Jira operation occurred.

See the [final documentation diff and Git checks](documentation-review.md) for the shared review evidence.

### ChatGPT project source synchronization

Use these two working-tree files after review. Verify SHA-256 against the original bytes. Synchronization remains unconfirmed because this session has no ChatGPT project upload tool.

```text
461e2a5131529f04b01c442c3f8c7d7b537a149e7551e578571500d4dcd25f43  docs/architecture.md
1557d80f3f561e2c32ac21fcd2bbbd90658d05b4a4d3e07038702787265bdc90  docs/docker-sandbox.md
```

### Next commit recommendation

After owner approval and a privacy review of the existing registration examples, include `docs/architecture.md`, `docs/docker-sandbox.md` and the ALZ-17 reports `credential-injection-review.md`, `local-configuration-report.md` and `documentation-review.md`. The sandbox guide links to the credential review. Keep local configuration, ALZ-16 work and `sbxenv.yaml` outside this commit.
