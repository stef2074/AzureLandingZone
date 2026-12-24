# ALZ-16 — Implementation report

## Current configuration

Use [sbxenv.yaml](../../../sbxenv.yaml) from the host repository root. It defines `alz`, Codex, workspace `.`, four CPUs, 8g memory and the local [Azure CLI mixin](../../../sandbox/azure-tools/azure-tools.yaml). Terraform and Azure MCP run on the host. **The final revised kit has not undergone a fresh build.** See the [implementation review](implementation-review.md) for the consolidated evidence.

## Activity 1 — Historical snapshot before cleanup

**Workflow C · Stage 4 · 2026-12-24 · Ready for owner review**

[Approval 10271](https://sjs-org.atlassian.net/browse/ALZ-16?focusedCommentId=10271) replaces the earlier increment sequence with three activities. This record covers the reproducible configuration and lifecycle guidance only. The files are ready for version control. The running sandbox has not been reprovisioned. Operational reproducibility remains unverified.

## Changes and preservation

Work took place in `alz` at `/home/stef/Code/AzureLandingZone`. The feature branch `feature/ALZ-16-configure-docker-sandbox` and local main now share `92dc1e5`. The earlier branch gap is resolved locally. The ALZ-18 branch remains at `bcddbb1`. The pre-existing analysis, plan, temporary configuration and mixed stash `7277d13` were preserved.

- Created the interim `alz.sbxenv.yaml` from the existing environment definition. Retained the name, Codex, repository workspace, four CPUs and 8g memory. Omitted the temporary secrets workspace and automatic ARM network grant. No host secret, permission or active policy changed.
- Created [azure-tools.yaml](../../../sandbox/azure-tools/azure-tools.yaml) from the stashed mixin. Kept the Azure CLI 2.94.1 and Azure MCP Server 3.0.3 downloads, integrity checks and ICU runtime found in the installed kit metadata. Removed Terraform and its unzip dependency from the recipe. Explicitly create the executable directory formerly supplied by the Terraform install step. MCP registration, credentials, RBAC and Azure queries belong to Activity 2.
- Updated [docker-sandbox.md](../../docker-sandbox.md) with inputs, prerequisites, evidence boundaries, lifecycle, recovery and security guidance. Created this report. No pre-existing files were removed.

**Filename decision.** The attempted edit of `sbxenv.yaml` failed with read-only filesystem error 30. `findmnt -T sbxenv.yaml` confirmed a read-only file mount. The mounted file then contained a temporary dependency and network hook. This led to the interim filename. The current root definition omits both. `git check-ignore -v .sbx/azure-tools/azure-tools.yaml` identified a global exclusion for `.sbx`. The new kit was moved to a Git-visible path. No ignore rules or mount permissions were changed. The interim filename and associated staging guidance are superseded.

## Evidence and limits

- Read the historical proposal and kit using `git show` against `7277d13^3`. Compared with the existing guest manifest at `/usr/share/sandbox/kit/azure-tools/kit.yaml`. The old recipe includes Terraform. It remains prohibited in the sandbox. All Terraform execution and authentication stay on the host under [ALZ-17](../ALZ-17/validation-report.md).
- Reused [ALZ-21 workspace evidence](../ALZ-21/validation-report.md) and [ALZ-18 scoped REST evidence](../ALZ-18/credential-injection-review.md). Neither establishes a clean build, unrestricted connectivity or MCP discovery. No successful operational test was repeated.
- Static inspection only. An inline Python check using existing PyYAML 6.0.4 parsed both YAML files, checked the complete environment mapping, resolved the local kit, checked schema and mixin kind, excluded Terraform and unzip, confirmed the executable directory and compared both checksum declarations with the stash. Passed. No downloaded artifacts were verified. `git diff --check` reported no tracked whitespace issues. `git --no-optional-locks status -sbuall` showed both new inputs as untracked.
- No software installation, guest lifecycle operation, permission change, Azure access, Terraform invocation, Git write or external update occurred. The built-in workload, Debian base and ICU package can change upstream. Local kit support, package compatibility and Docker schema acceptance require host evidence. Criteria 4, 6 and 10 remain partial.

## Outstanding host commands

The original unexecuted checklist targeted `alz.sbxenv.yaml` and expected a guest `azmcp` binary and four executable paths. Those expectations are retired. The following references apply only to separately authorized host lifecycle work from the repository root. See the [sandbox guide](../../docker-sandbox.md#sandbox-lifecycle-management) for recovery and preservation.

| Purpose | Current reference |
| --- | --- |
| Identify CLI and inspect workspace | `sbx version` and `sbx inspect alz` |
| Preview if supported | `sbx env plan sbxenv.yaml` |
| Create or resume | `sbx env run sbxenv.yaml` reattaches when the instance exists. |
| Fresh instance | Inspect mounts, policies and kit. Expect Codex, Git and Azure CLI 2.94.1. The mixin supplies neither Terraform nor Azure MCP. |
| Persistence | After approved stop with `sbx stop alz`, resume with the standard file and compare workspace and guest state. |

## Activity 2 — Host Azure MCP configuration

The project owner confirmed completion of the following work.

- Configured the dedicated Azure MCP service principal and assigned Reader permissions for read-only Azure resource discovery.
- Established the credential rotation policy for the service principal.
- Confirmed credential retrieval through the existing KWallet and KeePassXC mechanism using the entry `Azure/AI MCPs/Azure MCP Service Principal` in `Automation.kdbx`. Credentials remain on the host.
- Installed Azure MCP Server 3.0.3 on the host at `/home/stef/.dotnet/tools/azmcp`.

The standalone launcher approach was abandoned. Removed `scripts/azure-mcp.py` and its setup instructions. The host uses the existing KWallet and KeePassXC credential workflow. Codex accesses the registered `alz-azure` connection through the MCP gateway. The [inventory](mcp-validation-report.md) records 3 enabled subscriptions, 7 resource groups and 12 resources. The owner reported successful host Terraform launcher regression validation including the [Azure - Terraform Konsole profile](../../tutorials/terraform-keepassxc-authentication.md#konsole-profile).

## ALZ-16 cleanup — 2026-12-24

Removed the Azure MCP download, checksum, extraction, executable link and MCP-only ICU 76 runtime from the sandbox mixin. Retained Azure CLI 2.94.1, its SHA-256 check, CA certificates and curl.

Updated the [sandbox guide](../../docker-sandbox.md) to use the standard `sbxenv.yaml` and describe host-side Azure MCP through `alz-azure`. The earlier checklist is historical. Its custom filename and guest MCP checks no longer apply.

The host installation and existing sandbox were unchanged. No rebuild, repeat validation or Git operations were performed.
