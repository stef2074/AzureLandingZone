# Docker Sandbox

## Purpose and Scope

ALZ-16 establishes a secure, reproducible development environment for AzureLandingZone. The owner successfully recreated the `alz` sandbox using [sbxenv.yaml](../sbxenv.yaml) and retained the repository workspace. A cache-free build of the revised kit remains unverified. See the [implementation review](reports/ALZ-16/implementation-review.md) for evidence and outstanding criteria.

**Status:** Codex-assisted development in `alz` is in use. ALZ-16 is closed. The [post-closure report](reports/ALZ-16/sandbox-recreation-validation.md) records recreation results and remaining evidence gaps. All Terraform execution, including formatting, validation and backend access, belongs on the host. Use KeePassXC and KWallet only when authentication is required.

PowerShell, Ansible, Azure budgets, temporary lab infrastructure, hybrid identity, Active Directory migration, disaster recovery, and automated lab deployment and destruction are outside ALZ-16.

### ALZ-17 documentation boundary

The retired `alz-17` sandbox was authorized only for ALZ-17 documentation and static checks. It had no Azure or Terraform authorization.

[Decision 016](architecture.md#decision-016) records the owner’s workstation verification through a non-deploying Development plan. Keep the Python launcher session, KeePassXC database, KWallet access and credentials outside the sandbox. The exception grants no general host fallback.

## Development Environment Architecture

| Component | Intended responsibility |
| --- | --- |
| Host workstation | Shared workspace, authorized sandbox lifecycle and owner-operated Terraform |
| Docker Sandbox (`alz`) | Codex-assisted development and static documentation checks |
| Codex | Repository-aware implementation within approved scope |
| Git | Repository inspection and owner-authorized workflow |
| Terraform | Host only, including authentication and state operations |
| Azure CLI | CLI binary supplied for separately approved operations |
| Azure MCP Server | Host-side read-only discovery through the MCP gateway |
| ChatGPT, Jira, GitHub | Planning, work tracking, review, and source control integration |

The sandbox is associated with the AzureLandingZone repository. Shared workspace changes may affect persistent host files. Host execution is not an automatic fallback for development operations.

See [architecture.md](architecture.md), [engineering-principles.md](engineering-principles.md), and [AGENTS.md](../AGENTS.md) for architectural boundaries, engineering standards, and agent responsibilities.

## Environment Assessment

Complete assessment after documentation approval and before installation or configuration. Consult official vendor documentation for command syntax and behavior. Request local output only to establish environment-specific evidence; do not request command help output as a substitute for documentation.

- Verify host operating system, Docker Sandboxes version, existing sandbox configuration, and repository location.
- Identify installed tools, existing authentication arrangements, and relevant repository configuration without exposing credentials.
- Verify Jira and GitHub integration readiness and remaining capability checks.
- Evaluate supported reproducible sandbox configuration mechanisms, including kits or custom environments where supported by the installed version.
- Identify required network destinations, workspace sharing, persistence, and credential boundaries.
- Record findings and obtain approval of the configuration approach before implementation.

## Required Tooling

| Tool | Validation requirement | Status |
| --- | --- | --- |
| Docker Sandboxes | Supported version and dedicated sandbox lifecycle | Recreation verified with workspace retained |
| Codex | Availability in the shared workspace | CLI 0.180.0 operational after recreation |
| Git | Repository access and approved workflow | Git 2.47.3 operational after recreation |
| Jira and GitHub | Approved integration capabilities | Codex reads and ChatGPT creation, description edits and comments confirmed. Transition attribution and GitHub scope pending |
| Azure MCP Server | Supported read-only configuration and discovery tools | Host installation with discovery through `alz-azure` |

Record verified versions, installation sources, dependencies, and configuration after assessment. Obtain owner approval before installations or upgrades.

## Sandbox Configuration and Reproducibility

### Repository inputs

Use the standard [sbxenv.yaml](../sbxenv.yaml) from the host repository root.

| File | Configuration for a new workspace |
| --- | --- |
| `sbxenv.yaml` | Environment schema 1, local sandbox `alz`, built-in Codex agent, repository workspace `.`, four CPUs, `8g` memory and one local kit. |
| [Azure tools mixin](../sandbox/azure-tools/azure-tools.yaml) | Kit schema 3 for Linux AMD64. Builds from Debian Trixie slim and extracts Azure CLI 2.94.1 (Bookworm AMD64). |

The build checks the CLI package with SHA-256 before extraction. The base image, Debian packages and built-in workload follow upstream versions. Record resolved versions when building. The recipe specifies tool selection without guaranteeing identical image bytes. Direct package extraction skips dependency resolution. Verify compatibility on a fresh build.

Before creation, register `alz-azure` on the host. The `postCreate` hook automatically loads the existing registration with `sbx mcp load alz-azure --sandbox "$SBX_SANDBOX_NAME"`. Keep KeePassXC, KWallet, workstation sessions and deployment credentials on the host. Never put secrets in the shared checkout. Existing guest files, bindings and policies persist independently of edits to these files.

### Prerequisites and evidence

The historical target was Docker Sandboxes 0.55.0. Confirm local support for [environment files](https://docs.docker.com/sandboxes-cli/configuration/environment-files/) and [tool mixins](https://docs.docker.com/sandboxes/kits/author/tool-mixins/) before use. The builder needs the Docker kit frontend, base image, Debian repositories and `packages.microsoft.com`. Builder dependencies do not authorize guest network access. Review effective policy and approved agent authentication separately.

**Observed previously.** [ALZ-21](reports/ALZ-21/validation-report.md) records use of Codex and Git in `alz` and resumption with temporary inputs. That workaround applies only to the old environment. Keep Terraform execution on the host.

**[Post-closure validation](reports/ALZ-16/sandbox-recreation-validation.md).** Recreation succeeded and retained the repository workspace. Codex CLI 0.180.0, Git 2.47.3 and Azure CLI 2.94.1 were operational. Neither `terraform` nor `azmcp` was on the sandbox `PATH`. The sandbox had no temporary secrets mount or sandbox secret registrations.

The owner confirmed automatic MCP loading through `sbx inspect alz`. Codex discovered Management, Connectivity and Development through `subscription_list`. Cache-free kit building, effective network isolation and stop/resume persistence remain unverified.

## Authentication and Credential Management

- Use approved authentication mechanisms and least-privilege access.
- Verify tenant, subscription, identity, and effective permissions before Azure operations.
- Separate discovery and deployment identities where practical; document any approved exception.
- Keep tokens, credentials, and sensitive configuration outside version control and redact sensitive output.
- Determine supported credential storage, persistence, renewal, and revocation procedures during assessment.
- Obtain explicit authorization before credential or permission changes.

### Dynamic host credential injection

Decision 015 records host injection as a fallback for supported API clients. The procedures below are historical evidence for ALZ-18. They confer no current access authorization. Only non-secret markers reached the sandbox clients. Centralized Key Vault remains planned. Neither injection nor Key Vault is a sandbox Terraform prerequisite.

The [ALZ-18 review](reports/ALZ-18/credential-injection-review.md) records the verified credential injection mechanism and its operational limitations.

#### Host registration commands

During the ALZ-18 check, the owner ran these commands successfully on SS-Ultra and verified both sandbox-scoped registrations in the listing. The recreated `alz` sandbox had no sandbox secret registrations. Do not repeat registration during Increment 2B.

```sh
sbx secret set-custom --sandbox alz --host management.azure.com --env AZURE_ARM_TOKEN --placeholder sbx-alz-arm-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://management.azure.com/ --query accessToken --output tsv'
sbx secret set-custom --sandbox alz --host stlandingzonetfstate001.blob.core.windows.net --env AZURE_STORAGE_TOKEN --placeholder sbx-alz-storage-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://storage.azure.com/ --query accessToken --output tsv'
sbx secret ls
```

The host needs a valid Azure CLI session with the intended tenant and permissions. The proxy resolves each token on demand for its own audience and substitutes it in the matching Authorization header. Never run the embedded token commands separately or enable tracing. A client able to use the marker can exercise the host identity's permissions at that destination. Restrict destinations and privileges. These rules cover neither Microsoft Graph nor the Key Vault data plane. Storage registration alone establishes no backend access.

See Docker [custom secrets](https://docs.docker.com/sandboxes-cli/configuration/credentials/custom-secrets/), [set-custom](https://docs.docker.com/reference/cli/sbx/secret/set-custom/) and [ls](https://docs.docker.com/reference/cli/sbx/secret/ls/).

#### Removal procedure (unexecuted)

Docker documents [scoped removal by placeholder](https://docs.docker.com/reference/cli/sbx/secret/rm/). Only after separate authorization on SS-Ultra, list registrations, verify the scope and marker, run only the approved removal line and list again. Confirm unrelated registrations remain. Removal breaks dependent proxy requests and does not revoke issued Azure tokens. Confirm installed version support before use.

```sh
sbx secret ls
sbx secret rm --sandbox alz --placeholder sbx-alz-arm-token
sbx secret rm --sandbox alz --placeholder sbx-alz-storage-token
sbx secret ls
```

#### Verified ARM request in alz

```sh
az rest --method GET --url 'https://management.azure.com/subscriptions?api-version=2022-12-01' --skip-authorization-header --headers 'Authorization=Bearer sbx-alz-arm-token' --query 'value[].{name:displayName,state:state}'
```

Azure CLI skips automatic authorization and sends the literal Bearer prefix with the marker. Avoid redirects and debug output. The successful subscription listing verifies this ARM read only. See Microsoft [az rest](https://learn.microsoft.com/en-us/cli/azure/reference-index#az-rest) and [az account get-access-token](https://learn.microsoft.com/en-us/cli/azure/account#az-account-get-access-token).

## Azure MCP Server

Azure MCP Server 3.0.3 runs on the host. Codex accesses it through the `alz-azure` MCP connection. The dedicated service principal has Azure Reader access. Its credentials stay on the host and are retrieved through KWallet and KeePassXC. KWallet unlocks KeePassXC for host-side credential retrieval. The owner established a rotation policy for the discovery principal. Keep deployment credentials separate.

The MCP gateway exposes the registered `alz-azure` connection to Codex. The sandbox needs no local MCP registration, server binary or Azure CLI login for this path. The [inventory](reports/ALZ-16/mcp-validation-report.md) records successful reads with `subscription_list`, `group_list` and `group_resource_list` across 3 enabled subscriptions, 7 resource groups and 12 resources. Direct server lookup was unavailable.

Discovery scope for Management, Connectivity and Development includes the following items. The inventory establishes only the recorded reads.

- Subscriptions, Resource Groups, and resources.
- Virtual Networks and subnets.
- Virtual Machines and unattached managed disks.
- Cost information where supported and authorized.

Record unsupported queries or missing permissions as limitations. Do not grant additional permissions or enable write operations without owner approval. Verify the selected identity and read-only configuration without attempting a destructive operation against live infrastructure.

Verify server read-only settings and effective Azure RBAC separately.

## Network Access and Isolation

Restrict workspace and network access to approved resources and destinations. Assess GitHub, Jira, Codex, trusted package sources and separately approved discovery endpoints. Verify isolation and workspace persistence. Document approved network policy and exceptions.

## Terraform Remote State Access

The [ALZ-18 Blob REST check](reports/ALZ-18/remote-state-readiness.md) in `alz` returned HTTP 200 with zero entries for the temporary Development prefix. The properties request returned HTTP 404 (`BlobNotFound`). These observations establish neither current ownership nor availability. The [ARM checks](reports/ALZ-18/local-configuration-report.md) covered subscription listing and scoped metadata reads.

Those reads establish no Terraform credentials, backend access, locking or write capability. ALZ-16 requires no sandbox Terraform checks. Preserve the Management backend and independent states. Never initialize, migrate, modify or destroy state or infrastructure as a sandbox readiness test.

## Sandbox Lifecycle Management

### Host lifecycle procedures

These are separate owner operations. Use the host repository root and local Docker Sandboxes context. Confirm the target and installed CLI support first. The original ALZ-16 command checklist is historical. Use `sbx env run sbxenv.yaml` for approved creation or resumption. No lifecycle action is authorized by this guide.

1. **Inspect.** Review the environment plan, existing `alz` workspace mapping, kits, mounts, network policy and binding names. Redact sensitive output. Stop on unexpected access, credentials or workspace paths.
2. **Create or resume.** With approval, run the explicit environment file. [Docker documents](https://docs.docker.com/reference/cli/sbx/env/run/) creation when absent and reattachment without reprovisioning when present. An existing sandbox may still depend on its original mount. Reattachment cannot validate the revised recipe.
3. **Stop and resume.** Save work first. [Stop](https://docs.docker.com/reference/cli/sbx/stop/) retains guest state. Resume through the same environment file. Compare host workspace, guest tools, policy and approved authentication scope with the pre-stop inventory.
4. **Update or recreate.** Review changes and plan output first. Preserve host work, untracked files, the stash and necessary guest-only data outside the disposable guest. Confirm a usable recovery copy and a known-good configuration before separately authorizing removal. Never copy credentials into the repository. [Removal](https://docs.docker.com/reference/cli/sbx/rm/) deletes guest state and sandbox-scoped secrets and can remove a sandbox Git remote. Host mounts survive. Treat removal as destructive.
5. **Recover and verify.** After authorized removal, create from the reviewed files. Confirm workspace persistence, absence of the temporary mount and Terraform, Azure CLI 2.94.1, Codex and Git availability, and isolation. If creation fails, preserve sanitized diagnostics and stop. Restore only approved non-sensitive files from the recovery copy. Obtain owner review before retrying or re-establishing bindings. Never restore the historical kit wholesale.

## Security and Authorization Boundaries

Follow the project-specific requirements in [AGENTS.md](../AGENTS.md). The project owner retains state-changing Git operations and final approval. No unapproved installations, permission changes, external writes, infrastructure modifications, destructive operations, or operations with financial consequences are permitted. Preserve existing Azure infrastructure and Terraform state. Do not automatically fall back to host execution.

## Operational Validation

The checklist below reflects the historical ALZ-16 review. See the [recreation report](reports/ALZ-16/sandbox-recreation-validation.md) for subsequent evidence.

Execute incrementally with owner approval at phase boundaries. Record actual results, limitations, and decisions in ALZ-16.

- [x] Baseline documentation approved and synchronized under ALZ-21.
- [ ] Environment assessment completed and configuration approach approved.
- [ ] Jira and GitHub integration capabilities verified.
- [ ] Dedicated sandbox operational; workspace, isolation, network, and persistence verified.
- [ ] Development tools and approved integrations verified.
- [ ] For authorized discovery, identity, subscription scope and effective permissions verified.
- [ ] Azure MCP Server read-only configuration, RBAC, and supported discovery queries verified.
- [ ] Credential boundaries and reproducible setup and lifecycle procedures verified.
- [ ] Git workflow and agent approval boundaries verified.
- [x] Repository guidance reconciled with the available ALZ-16 evidence.
- [x] Host Terraform launcher regression passed, including the `Azure - Terraform` Konsole profile (owner-reported).
- [x] MCP subscription, resource group and resource listing succeeded.
- [ ] Project owner acceptance obtained.

## Official Vendor Documentation

- [Docker Sandboxes release notes](https://docs.docker.com/ai/sandboxes/release-notes/)
- [Docker Sandboxes architecture](https://docs.docker.com/ai/sandboxes/architecture/)
- [Docker Sandboxes customization](https://docs.docker.com/ai/sandboxes/customize/)
- [Docker Sandboxes custom environments](https://docs.docker.com/ai/sandboxes/agents/custom-environments/)
- [Azure MCP Server overview](https://learn.microsoft.com/en-us/azure/developer/azure-mcp-server/overview)
- [Azure MCP Server tools](https://learn.microsoft.com/en-us/azure/developer/azure-mcp-server/tools)
- [Azure MCP Server security](https://learn.microsoft.com/en-us/azure/developer/azure-mcp-server/security)

Confirm documentation applicability to installed versions during environment assessment.
