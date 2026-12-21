# ALZ-18 — Docker Sandbox credential injection review

**Current status** — ARM configuration reads succeeded. See [Increment 2B](#increment-2b-resumption) for the restored bindings and verified syntax. Earlier blockers are historical.

**Historical inspection** — **Inspection complete. Owner review pending.** ALZ-16 records successful Azure Resource Manager (ARM) and Storage proxy tests. The current sandbox files declare ARM network access. They do not establish whether the host still has the injection rules or which non-secret markers those rules accept.

## Scope and evidence

Workflow A covered static inspection in the `alz` sandbox on branch `feature/ALZ-17-deploy-centralized-key-vault`. The review used local documentation, configuration, file listings, environment variable names and read-only Git inspection (Git 2.47.3). The ALZ-16 reports, local configuration report and `sbxenv.yaml` were untracked at inspection time.

No Azure requests, authentication experiments, credential retrieval or sandbox changes were performed. The secret workspace contents were excluded. This report is the only file created.

## Historical authentication mechanism

The ALZ-16 credential assessment (local-only `docs/reports/ALZ-16/ALZ-16-credential-assessment.md#L24`) describes host Azure CLI authentication and Docker Sandbox HTTPS header substitution. The client supplies a non-secret Authorization header value. For a matching destination and header, the host proxy replaces the marker with the appropriate bearer credential before forwarding the request. The client does not need the real token. ARM and Blob Storage require separate token audiences and destination rules.

The Terraform credential assessment (local-only `docs/reports/ALZ-16/ALZ-16-terraform-credential-assessment.md#L9`) records owner-reported successful ARM and Storage tests with Docker Sandboxes 0.55.0, Azure CLI 2.94.1 and no sandbox CLI session. This later evidence supplements the pending checks in [Docker Sandbox documentation](../../docker-sandbox.md). It establishes neither the client used for those tests nor current permissions, a local Azure login or Terraform authentication.

## Current sandbox evidence

| Observation | What it establishes |
|---|---|
| Local-only `sbxenv.yaml` declares a post-create allowance for `management.azure.com:443` | ARM network access is configured for creation. Effective host policy was unavailable. The file contains no Azure injection binding or explicit Storage allowance. |
| HTTPS proxy variable names are present | Proxy settings exist. Their presence cannot confirm credential substitution. |
| Azure tools kit (local-only `.sbx/azure-tools/azure-tools.yaml`) specifies Azure CLI 2.94.1 | The build definition supplies tooling. It contains no Azure marker definition. |
| The configured read-only workspace directory `/dev/shm/alz-secrets-test` exists | Only directory presence was checked. The secret delivery assessment (local-only `docs/reports/ALZ-16/ALZ-16-secret-delivery-assessment.md`) distinguishes file delivery from proxy injection. |
| No authentication helper was identified in the repository or inspected guest script locations. No Azure-specific marker variable name was identified. | The original helper and literal markers could not be recovered locally. Host scripts were outside the inspection. |
| The `sbx` management CLI was unavailable in the guest, including a login shell | Active host bindings could not be listed from this environment. |

## Non-secret request syntax

The ALZ-16 proposed REST procedure (local-only `docs/reports/ALZ-16/ALZ-16-credential-assessment.md#L38`) translates to the following **unexecuted template** for listing subscriptions. The angle-bracketed text represents the entire configured header value. It is not a known marker. Whether the client must include a literal `Bearer ` prefix remains unverified.

```sh
az rest --method GET --url 'https://management.azure.com/subscriptions?api-version=2022-12-01' --skip-authorization-header --headers 'Authorization=<configured non-secret ARM header value>' --output none
```

For a subscription-scoped request, include the approved subscription ID explicitly in the fully qualified resource URL and use the endpoint's API version. Disable automatic CLI authorization so the supplied header reaches the proxy. Avoid debug logging, tracing and redirects. Never substitute a real credential into this template. Storage requires its own approved destination and marker.

## Outstanding blockers

The [ALZ-18 local configuration report](local-configuration-report.md#L85) independently records the missing ARM marker. Resolving the gap requires existing host-side, non-secret rule metadata for sandbox `alz` showing whether each binding remains enabled, its destination and its exact expected header syntax. The original sanitized helper or test instructions could also establish the client and marker format. A historical helper alone cannot establish current binding status.

Until that evidence is available, both continued operation and removal remain unconfirmed. No repeat authentication experiment is needed to inspect the rule definitions.

## Increment 2B resumption

The owner confirmed successful restoration of both sandbox-scoped registrations, host Azure CLI authentication and access to all three subscriptions. This supersedes the earlier missing-marker blocker. Both rules target the Authorization header in sandbox `alz` and resolve host Azure CLI access tokens on demand for their respective audiences.

| Audience | Destination | Environment variable | Non-secret placeholder |
|---|---|---|---|
| ARM | management.azure.com | AZURE_ARM_TOKEN | sbx-alz-arm-token |
| Storage | stlandingzonetfstate001.blob.core.windows.net | AZURE_STORAGE_TOKEN | sbx-alz-storage-token |

### Request verified in the sandbox

```sh
az rest --method GET --url 'https://management.azure.com/subscriptions?api-version=2022-12-01' --skip-authorization-header --headers 'Authorization=Bearer sbx-alz-arm-token' --query 'value[].{name:displayName,state:state}'
```

The literal Bearer prefix precedes the ARM marker. Azure CLI 2.94.1 skipped automatic authorization. The list and scoped metadata reads succeeded as described in the [configuration report](local-configuration-report.md#7-increment-2b-resumption). This verifies the ARM request path for those reads. Storage registration is owner-confirmed only. No Blob endpoint, historical authentication experiment or Terraform authentication check was run.

See Docker [custom secrets](https://docs.docker.com/sandboxes-cli/configuration/credentials/custom-secrets/) for local substitution, header restrictions and dynamic sources, and Microsoft [az rest](https://learn.microsoft.com/en-us/cli/azure/reference-index#az-rest) and [az account get-access-token](https://learn.microsoft.com/en-us/cli/azure/account#az-account-get-access-token) for request and token options.

### Host registration commands

The project owner ran these commands successfully on SS-Ultra and verified both sandbox-scoped registrations in the listing. This is a record of the existing setup. Do not repeat registration during Increment 2B.

```sh
sbx secret set-custom --sandbox alz --host management.azure.com --env AZURE_ARM_TOKEN --placeholder sbx-alz-arm-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://management.azure.com/ --query accessToken --output tsv'
sbx secret set-custom --sandbox alz --host stlandingzonetfstate001.blob.core.windows.net --env AZURE_STORAGE_TOKEN --placeholder sbx-alz-storage-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://storage.azure.com/ --query accessToken --output tsv'
sbx secret ls
```

The host needs a valid Azure CLI session with the intended tenant and permissions. The proxy resolves each token on demand for its own audience and substitutes it in the matching Authorization header. Never run the embedded token commands separately or enable tracing. A client able to use the marker can exercise the host identity's permissions at that destination. Restrict destinations and privileges. These rules cover neither Microsoft Graph nor the Key Vault data plane. Storage registration alone establishes no backend access.

See Docker [custom secrets](https://docs.docker.com/sandboxes-cli/configuration/credentials/custom-secrets/), [set-custom](https://docs.docker.com/reference/cli/sbx/secret/set-custom/) and [ls](https://docs.docker.com/reference/cli/sbx/secret/ls/).

### Removal procedure (unexecuted)

Docker documents [scoped removal by placeholder](https://docs.docker.com/reference/cli/sbx/secret/rm/). Only after separate authorization on SS-Ultra, list registrations, verify the scope and marker, run only the approved removal line and list again. Confirm unrelated registrations remain. Removal breaks dependent proxy requests and does not revoke issued Azure tokens. Confirm installed version support before use.

```sh
sbx secret ls
sbx secret rm --sandbox alz --placeholder sbx-alz-arm-token
sbx secret rm --sandbox alz --placeholder sbx-alz-storage-token
sbx secret ls
```

### Increment 2B decision and review

Azure Key Vault remains the preferred centralized secret store. Docker Sandbox dynamic host credential injection is an approved fallback for supported API clients. The two can complement each other. Minimize sandbox exposure by keeping credentials on the host and supplying only non-secret markers to clients. Establish Terraform AzureRM provider and Management backend authentication independently. This decision leaves the approved ALZ-18 deployment plan and execution boundaries unchanged.

The owner-supplied command history supersedes the reconstructions. Earlier inspection findings and the unexecuted template above remain historical evidence. This pass checked Docker documentation and preserved the verified ARM example without replaying it. No registration, removal, authentication test or state access occurred. See the [configuration checks and remaining inputs](local-configuration-report.md#8-increment-2b-completion-review) for environment, documentation access limits and verification. Owner review pending.
