# Docker Sandbox

## Purpose and Scope

ALZ-16 establishes a secure, reproducible development environment for AzureLandingZone. This document defines approved requirements and the assessment, configuration, and validation sequence. It is not yet an operational setup tutorial.

**Status:** Planned configuration; operational readiness pending validation.

PowerShell, Ansible, Azure budgets, temporary lab infrastructure, hybrid identity, Active Directory migration, disaster recovery, and automated lab deployment and destruction are outside ALZ-16.

### ALZ-17 documentation boundary

The owner approved `alz-17` for documentation and static checks only. It has no authorization for Terraform execution or Azure authentication. The standard development sandbox is `alz`, with ALZ-16 readiness still pending.

[Decision 016](architecture.md#decision-016) records the owner’s workstation verification through a non-deploying Development plan. Keep the Python launcher session, KeePassXC database, KWallet access and credentials outside the sandbox. The exception grants no general host fallback.

## Development Environment Architecture

| Component | Intended responsibility |
| --- | --- |
| Host workstation | Repository workspace, environment inspection, authorized sandbox lifecycle management |
| Docker Sandbox (`alz`) | Dedicated ALZ development execution environment |
| Codex | Repository-aware implementation within approved scope |
| Git | Repository inspection and owner-authorized workflow |
| Terraform | Infrastructure management and remote state access |
| Azure CLI | Authorized Azure operations and verification |
| Azure MCP Server | Initial read-only Azure discovery |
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
| Docker Sandboxes | Supported version and dedicated sandbox lifecycle | Pending |
| Codex | Available and authenticated within the sandbox | Pending |
| Git | Repository access and approved workflow | Pending |
| Terraform CLI | Compatible version and required providers | Pending |
| Azure CLI | Available and authenticated within the sandbox | Pending |
| Azure MCP Server | Supported read-only configuration and discovery tools | Pending |

Record verified versions, installation sources, dependencies, and configuration after assessment. Obtain owner approval before installations or upgrades.

## Sandbox Configuration and Reproducibility

Maintain version-controlled, non-sensitive configuration and setup procedures. The configuration format, file locations, installation commands, and version constraints remain pending assessment and approval.

Create the dedicated sandbox named `alz`, associate it with the repository, configure the approved tools, and verify persistence and isolation. Document how to reproduce the environment without copying credentials or relying on undocumented manual changes.

## Authentication and Credential Management

- Use approved authentication mechanisms and least-privilege access.
- Verify tenant, subscription, identity, and effective permissions before Azure operations.
- Separate discovery and deployment identities where practical; document any approved exception.
- Keep tokens, credentials, and sensitive configuration outside version control and redact sensitive output.
- Determine supported credential storage, persistence, renewal, and revocation procedures during assessment.
- Obtain explicit authorization before credential or permission changes.

### Dynamic host credential injection

Azure Key Vault remains the preferred centralized secret store. Docker Sandbox dynamic host credential injection is an approved fallback for supported API clients. The two can complement each other. Minimize sandbox exposure by keeping credentials on the host and supplying only non-secret markers to clients. Establish Terraform AzureRM provider and Management backend authentication independently. This decision leaves the approved ALZ-18 deployment plan and execution boundaries unchanged.

The [ALZ-18 review](reports/ALZ-18/credential-injection-review.md) records the verified credential injection mechanism and its operational limitations.

#### Host registration commands

The project owner ran these commands successfully on SS-Ultra and verified both sandbox-scoped registrations in the listing. This is a record of the existing setup. Do not repeat registration during Increment 2B.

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

Configure the local Azure MCP Server for initial read-only discovery using supported read-only settings and least-privilege Azure RBAC. Both controls must be verified; tool-level read-only configuration does not replace Azure authorization.

Validate supported discovery operations across approved Management, Connectivity, and Development subscriptions:

- Subscriptions, Resource Groups, and resources.
- Virtual Networks and subnets.
- Virtual Machines and unattached managed disks.
- Cost information where supported and authorized.

Record unsupported queries or missing permissions as limitations. Do not grant additional permissions or enable write operations without owner approval. Verify the selected identity and read-only configuration without attempting a destructive operation against live infrastructure.

The server version, installation method, transport, client configuration, authentication mechanism, and effective RBAC assignments remain pending assessment.

## Network Access and Isolation

Restrict workspace and network access to approved resources and destinations. Assess access needed for GitHub, Codex, trusted package sources, Terraform providers, Azure authentication and APIs, and the remote state backend. Verify actual sandbox isolation and workspace persistence; do not assume shared files are protected from modification. Document approved network policy and exceptions.

## Terraform Remote State Access

The [ALZ-18 scoped Blob REST check](reports/ALZ-18/remote-state-readiness.md) established a container listing for a temporary key prefix in `alz`. Neither that listing nor the ARM read establishes Terraform provider authentication, backend access or locking in the sandbox. Verify these independently under ALZ-16.

Preserve existing independent Terraform states and the Management subscription backend. Verify backend configuration and effective access using the existing repository configuration. Do not migrate, overwrite, delete, or modify state during readiness validation. Any backend initialization or validation that could create or change remote state requires explicit approval; select non-mutating checks first. Do not run infrastructure deployment or destruction as a readiness test.

## Sandbox Lifecycle Management

Document verified procedures for creation, start or resume, stop, inspection, updates, recreation, and removal. Establish which workspace files, tool installations, configuration, and authentication data persist across each operation. Verify recovery and reproducibility without risking unrelated workspaces or existing Azure resources. Obtain approval before lifecycle operations that modify the environment or remove data.

Exact commands and recovery procedures will be added after assessment and validation against the installed Docker Sandboxes version.

## Security and Authorization Boundaries

Follow the project-specific requirements in [AGENTS.md](../AGENTS.md). The project owner retains state-changing Git operations and final approval. No unapproved installations, permission changes, external writes, infrastructure modifications, destructive operations, or operations with financial consequences are permitted. Preserve existing Azure infrastructure and Terraform state. Do not automatically fall back to host execution.

## Operational Validation

Execute incrementally with owner approval at phase boundaries. Record actual results, limitations, and decisions in ALZ-16.

- [ ] Documentation approved and synchronized.
- [ ] Environment assessment completed and configuration approach approved.
- [ ] Jira and GitHub integration capabilities verified.
- [ ] Dedicated sandbox operational; workspace, isolation, network, and persistence verified.
- [ ] Required tooling and Terraform provider availability verified.
- [ ] Azure authentication, subscription targeting, and effective permissions verified.
- [ ] Existing remote Terraform backend access verified without unauthorized state changes.
- [ ] Azure MCP Server read-only configuration, RBAC, and supported discovery queries verified.
- [ ] Credential boundaries and reproducible setup and lifecycle procedures verified.
- [ ] Git workflow and agent approval boundaries verified.
- [ ] Documentation reconciled with verified configuration and validation results.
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
