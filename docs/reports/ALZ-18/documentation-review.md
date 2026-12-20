# ALZ-18 documentation review

## Increment 2B consolidated review

Owner review pending. The [local verification](local-configuration-report.md#10-consolidated-checkpoint) confirms matching public IPv4 egress to the approved echo service, protected ignored files and the Temporary Development configuration. Verify both intended Key Vault network paths before deployment. All other execution gates remain in effect.

The architecture and sandbox guide agree on Key Vault preference, supported host injection and independent Terraform authentication. The revised sentence retains the link to the [credential review](credential-injection-review.md) and replaces the earlier readiness exception wording. Existing evidence covers ARM reads only. Storage registration does not verify backend access. The guide retains environment-specific registration names, which need owner review before publication.

Initial and final `git status -sb` showed only the two tracked documentation edits, the three untracked ALZ-17 reports listed below, the ALZ-16 report directory and `sbxenv.yaml`. Nothing was staged. `git diff --stat` showed 43 insertions and two deletions. Working-tree and cached `git diff --check` passed. The untracked reports were checked separately for trailing whitespace.

### ChatGPT project source synchronization

Use these two working-tree files after review. Verify SHA-256 against the original bytes. Synchronization remains unconfirmed because this session has no ChatGPT project upload tool.

```text
461e2a5131529f04b01c442c3f8c7d7b537a149e7551e578571500d4dcd25f43  docs/architecture.md
1557d80f3f561e2c32ac21fcd2bbbd90658d05b4a4d3e07038702787265bdc90  docs/docker-sandbox.md
```

### Next commit recommendation

After owner approval and a privacy review of the existing registration examples, include `docs/architecture.md`, `docs/docker-sandbox.md` and the ALZ-17 reports `credential-injection-review.md`, `local-configuration-report.md` and `documentation-review.md`. The sandbox guide links to the credential review. Keep local configuration, ALZ-16 work and `sbxenv.yaml` outside this commit.

## Final documentation diff

Working tree against HEAD (7e93d60). Host and storage names are masked, blank context lines have no trailing space and registration markers are non-secret. The earlier snapshot is superseded only by the requested sentence change and privacy edits.

````diff
diff --git a/docs/architecture.md b/docs/architecture.md
index ca803fe..9730562 100644
--- a/docs/architecture.md
+++ b/docs/architecture.md
@@ -442,6 +442,8 @@ Implementation and validation remain pending under ALZ-16.

 Centralized credential and secret management uses Azure Key Vault in the Management subscription.

+Azure Key Vault remains the preferred centralized secret store. Docker Sandbox dynamic host credential injection is an approved fallback for supported API clients. The two can complement each other. Minimize sandbox exposure by keeping credentials on the host and supplying only non-secret markers to clients. Establish Terraform AzureRM provider and Management backend authentication independently. This decision leaves the approved ALZ-17 deployment plan and execution boundaries unchanged. See the [sandbox procedure](docker-sandbox.md#dynamic-host-credential-injection) for scope and limitations.
+
 Azure Key Vault infrastructure is defined using a reusable Terraform module that receives environment-specific configuration through variables.

 Secret values are managed independently of Terraform.
@@ -475,7 +477,7 @@ Possible future additions include:

 ## Terraform Authentication

-Initial local Terraform execution used Azure CLI authentication. Development execution requires the dedicated Docker Sandbox `alz`, as defined in `AGENTS.md` and `docs/engineering-principles.md`. The sandbox authentication mechanism, tooling, network access, and remote state access remain pending configuration and verification. Azure MCP Server discovery requires supported read-only configuration and least-privilege Azure RBAC; separate discovery and deployment identities where practical. Host execution is not an automatic fallback.
+Initial local Terraform execution used Azure CLI authentication. Development execution requires the dedicated Docker Sandbox `alz`, as defined in `AGENTS.md` and `docs/engineering-principles.md`. ARM metadata reads through host injection succeeded. Broader tooling, network access, Terraform authentication and remote state readiness remain pending verification. Azure MCP Server discovery requires supported read-only configuration and least-privilege Azure RBAC; separate discovery and deployment identities where practical. Host execution is not an automatic fallback.

 Automated deployments should use Managed Identity or Workload Identity Federation instead of long-lived credentials.

@@ -484,7 +486,7 @@ JobAssistant GitHub Actions authentication uses Microsoft Entra Workload Identit
 Authentication strategy:

 ```text
-Sandbox Development           -> Authentication pending approval and verification
+Sandbox Development           -> ARM reads verified, Terraform authentication pending
 Azure MCP Server discovery    -> Read-only access; identity pending approval and verification
 Azure-hosted automation       -> Managed Identity
 GitHub Actions                -> Workload Identity Federation / OIDC
diff --git a/docs/docker-sandbox.md b/docs/docker-sandbox.md
index 9871b0e..bada77b 100644
--- a/docs/docker-sandbox.md
+++ b/docs/docker-sandbox.md
@@ -64,6 +64,45 @@ Create the dedicated sandbox named `alz`, associate it with the repository, conf
 - Determine supported credential storage, persistence, renewal, and revocation procedures during assessment.
 - Obtain explicit authorization before credential or permission changes.

+### Dynamic host credential injection
+
+Azure Key Vault remains the preferred centralized secret store. Docker Sandbox dynamic host credential injection is an approved fallback for supported API clients. The two can complement each other. Minimize sandbox exposure by keeping credentials on the host and supplying only non-secret markers to clients. Establish Terraform AzureRM provider and Management backend authentication independently. This decision leaves the approved ALZ-17 deployment plan and execution boundaries unchanged.
+
+The [ALZ-17 review](reports/ALZ-17/credential-injection-review.md) records the verified credential injection mechanism and its operational limitations.
+
+#### Host registration commands
+
+The project owner ran these commands successfully on the owner host and verified both sandbox-scoped registrations in the listing. This is a record of the existing setup. Do not repeat registration during Increment 2B.
+
+```sh
+sbx secret set-custom --sandbox alz --host management.azure.com --env AZURE_ARM_TOKEN --placeholder sbx-alz-arm-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://management.azure.com/ --query accessToken --output tsv'
+sbx secret set-custom --sandbox alz --host <storage-account>.blob.core.windows.net --env AZURE_STORAGE_TOKEN --placeholder sbx-alz-storage-token --header Authorization --refresh on-demand --command 'az account get-access-token --resource https://storage.azure.com/ --query accessToken --output tsv'
+sbx secret ls
+```
+
+The host needs a valid Azure CLI session with the intended tenant and permissions. The proxy resolves each token on demand for its own audience and substitutes it in the matching Authorization header. Never run the embedded token commands separately or enable tracing. A client able to use the marker can exercise the host identity's permissions at that destination. Restrict destinations and privileges. These rules cover neither Microsoft Graph nor the Key Vault data plane. Storage registration alone establishes no backend access.
+
+See Docker [custom secrets](https://docs.docker.com/sandboxes-cli/configuration/credentials/custom-secrets/), [set-custom](https://docs.docker.com/reference/cli/sbx/secret/set-custom/) and [ls](https://docs.docker.com/reference/cli/sbx/secret/ls/).
+
+#### Removal procedure (unexecuted)
+
+Docker documents [scoped removal by placeholder](https://docs.docker.com/reference/cli/sbx/secret/rm/). Only after separate authorization on the owner host, list registrations, verify the scope and marker, run only the approved removal line and list again. Confirm unrelated registrations remain. Removal breaks dependent proxy requests and does not revoke issued Azure tokens. Confirm installed version support before use.
+
+```sh
+sbx secret ls
+sbx secret rm --sandbox alz --placeholder sbx-alz-arm-token
+sbx secret rm --sandbox alz --placeholder sbx-alz-storage-token
+sbx secret ls
+```
+
+#### Verified ARM request in alz
+
+```sh
+az rest --method GET --url 'https://management.azure.com/subscriptions?api-version=2022-12-01' --skip-authorization-header --headers 'Authorization=Bearer sbx-alz-arm-token' --query 'value[].{name:displayName,state:state}'
+```
+
+Azure CLI skips automatic authorization and sends the literal Bearer prefix with the marker. Avoid redirects and debug output. The successful subscription listing verifies this ARM read only. See Microsoft [az rest](https://learn.microsoft.com/en-us/cli/azure/reference-index#az-rest) and [az account get-access-token](https://learn.microsoft.com/en-us/cli/azure/account#az-account-get-access-token).
+
 ## Azure MCP Server

 Configure the local Azure MCP Server for initial read-only discovery using supported read-only settings and least-privilege Azure RBAC. Both controls must be verified; tool-level read-only configuration does not replace Azure authorization.
````
