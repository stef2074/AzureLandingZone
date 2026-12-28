# Local Terraform authentication with KeePassXC

The owner verified this workflow on SS-Ultra with Fedora Linux, KDE Plasma and Konsole. A private Python launcher opens a shell for one configured deployment. KWallet unlocks the KeePassXC database. Microsoft Entra authenticates the service principal whose credentials are stored inside it. These are separate steps, so a successful database check alone says nothing about Azure permissions.

**Scope.** [Decision 016](../architecture.md#decision-016) covers the owner's verification through a non-deploying plan for temporary Development in [Platform Management](../../platform/management/README.md). The commands below document that workstation procedure. Obtain separate authorization before any repeat run, credential change or permission change. Do not run them in the documentation checkout or any sandbox. The retired `alz-17` sandbox supported documentation only. This exception grants no general host fallback.

**Sandbox validation.** After ALZ-16 closed, the owner [recreated `alz`](../reports/ALZ-16/sandbox-recreation-validation.md) with the repository workspace retained and confirmed through `sbx inspect alz` that the host-registered Azure MCP connection `alz-azure` loaded automatically. Codex used `subscription_list` to discover three enabled subscriptions (Management, Connectivity and Development). This verified read access for that query alone. It established no Terraform authentication, backend access, locking or write permissions. Cache-free kit building, effective network isolation and stop/resume persistence remain unverified.

**Host only.** The owner runs every Terraform command on the host, including formatting and validation. Keep the authenticated launcher session, KeePassXC database, KWallet access and credentials outside the sandbox. Retrieve credentials only when authentication is required.

## Identity and state boundaries

The owner approved the rename from `sp-alz-terraform` to `sp-terraform` and verified Management authentication and RBAC changes for [ALZ-18](../reports/ALZ-18/key-vault-implementation.md). Management uses `platform-management.tfstate`. The vault-scoped Key Vault Secrets Officer assignment belongs to the owner.

### Historical ALZ-17 Development check

The owner verified these two assignments for the earlier procedure.

| Purpose | Role | Exact scope |
| --- | --- | --- |
| AzureRM resource operations | Contributor | Development subscription |
| Entra access to Terraform state | Storage Blob Data Contributor | Management subscription, storage account `stlandingzonetfstate001`, container `tfstate` |

The provider targets Development. The backend stays in Management and uses `platform-management-development.tfstate`. Verify the local backend, the provider's `target_subscription_id`, workspace and cached settings independently before initialization. Never substitute the permanent `platform-management.tfstate` key. The container role can modify or delete other state blobs too. Separate keys organize state but cannot restrict this identity to one blob.

Contributor permits resource changes. The plan-only restriction comes from owner authorization. These assignments do not grant general Management or Connectivity access, authority to assign roles or permission to run every ALZ root. Preserve each root's approved Azure CLI procedures and [JobAssistant GitHub Actions federation](../../applications/jobassistant/github-oidc/README.md). Centralized Azure Key Vault and the preference for managed identity or workload identity federation in automation remain unchanged.

### Provision the service principal

This checklist describes the verified configuration using placeholders for environment-specific identifiers. It does not reconstruct the original provisioning commands. Confirm existing objects before creating anything. Obtain separate owner approval for identity creation, permission assignments and credentials. Use an authorized administrator for each operation.

1. **Register the application.** In the intended Microsoft Entra tenant, register the dedicated application for local Terraform use. Record the directory ID as `<tenant-id>` and the application (client) ID as `<client-id>`. Keep the JobAssistant federated application separate.
2. **Identify the service principal.** Check Enterprise applications for the tenant-local service principal created with the registration. If absent, have the authorized administrator create it for that application. Match the client ID and use the service principal object ID `<principal-object-id>` for Azure role assignments.
3. **Assign and verify the two roles.** Select that same principal at each scope below. Confirm the effective assignments before testing. Development Contributor does not provide access to the Management backend.

| Role | Azure resource scope |
| --- | --- |
| Contributor | `/subscriptions/<development-subscription-id>` |
| Storage Blob Data Contributor | `/subscriptions/<management-subscription-id>/resourceGroups/<state-resource-group>/providers/Microsoft.Storage/storageAccounts/<state-storage-account>/blobServices/default/containers/tfstate` |

Use the existing Management backend resource group and storage account in the second path. The scope ends at the container. Do not append the state key or broaden the assignment to the account, resource group or Management subscription.

4. **Create the application credential.** Under the registration's Certificates & secrets, create the approved client secret. The verified credential named `terraform-local-auth` expires June 18, 2027 at 21:22:40 UTC. Rotation is planned for May 19, 2027. Verify the actual expiration of any new credential separately.
5. **Protect the credential immediately.** Prepare the Automation database before issuing a secret. Use the approved secure entry process to store `<client-id>` as the entry username and the one-time client secret value as its password. Never put the value in YAML, notes, command arguments, the clipboard or a report. If the value is unavailable, stop and request authorized replacement. The secret ID cannot authenticate the application.

## Workstation prerequisites

Use a trusted, private KDE session. Disable tracing and terminal recording. The launcher needs Python 3 with PyYAML, Terraform, `keepassxc-cli` and, for KWallet mode, `secret-tool`. Verify the interpreter used by Konsole has PyYAML available. The launcher is maintained outside ALZ at `~/Code/Private/Python/Azure/`. The following tree shows selected paths.

```text
Azure/
├── __main__.py
├── config/
│   ├── terraform.yaml
│   └── mcp.yaml
├── MCP/
├── shared/
└── Terraform/
```

Review the launcher, selected configuration, Terraform root and provider provenance before giving them access to credentials. Keep private files outside the shared checkout.

## Prepare the Automation database

The owner used a dedicated database at `~/Documents/KeePassXC/Automation.kdbx`. This keeps the automation entry separate from general-purpose password entries. When checking an existing setup, preserve the database and avoid overwriting an existing entry.

| KeePassXC setting | Owner-verified value |
| --- | --- |
| Name and description | Automation, Automation Identities |
| Format and encryption | KDBX 4, AES-256 |
| Key derivation | Argon2d, 10 transform rounds, 64 MiB memory, 4 threads |
| Master password | 32 randomly generated characters |
| Directory and file modes | `700` for the directory, `600` for the database |

The master password unlocks the database. The client secret authenticates to Entra. Keep the two distinct. The owner copied the existing credential directly between KeePassXC databases without a plaintext database export.

```text
Automation
└── Azure
    └── Terraform
        └── Terraform Service Principal
```

The entry username holds the Microsoft Entra application client ID. Its password holds the client secret value. The application object ID and the secret's name or ID cannot replace these values.

Check permissions and ownership on the workstation.

```sh
stat -c '%a %U %G %n' ~/Documents/KeePassXC ~/Documents/KeePassXC/Automation.kdbx
```

Expect the intended owner, directory mode `700` and database mode `600`. Stop if access is broader or ownership is unexpected. These modes restrict other users but do not separate processes running as the owner.

## Configure KWallet access

Check the existing Secret Service provider in the same desktop session.

```sh
command -v secret-tool && busctl --user status org.freedesktop.secrets
```

The verified KDE provider was `ksecretd`. Preserve it. If the command is missing or the service differs, resolve that discrepancy before storing anything.

For authorized setup only, use the interactive prompt to store the **database password**. Check for an existing matching item first to avoid replacing a working credential. Never display the password, use the clipboard, pass it as an argument or put it in plaintext configuration.

```sh
secret-tool store --label="KeePassXC Automation Database" application azure-launcher database Automation.kdbx
```

The lookup matches the `application` attribute and database filename. The label is descriptive. Use the complete pipeline below in a private Bash terminal. Never run the lookup on its own.

```bash
(set -o pipefail; secret-tool lookup application azure-launcher database Automation.kdbx | keepassxc-cli db-info ~/Documents/KeePassXC/Automation.kdbx)
```

The pipe sends the password directly to the database command. `pipefail` makes a failure on either side visible. Successful database information confirms that the supplied password opens the file. It does not test the entry or the service principal. Keep metadata private.

**KWallet is not a process isolation boundary.** Other processes running as the same user may be able to request the stored password while the wallet is unlocked. Use a trusted session, limit applications running under that account and lock the wallet when appropriate.

## Select the deployment in YAML

The Terraform configuration file is `config/terraform.yaml` under the launcher directory. Substitute the approved tenant and Development subscription identifiers privately. The entry path starts inside the database. No credential value belongs in YAML.

```yaml
operation: terraform

tenant:
  name: "<tenant-name>"
  tenant_id: "<tenant-id>"

subscription:
  name: Development
  subscription_id: "<development-subscription-id>"

deployment:
  name: ALZ - Platform Management (Development)
  working_directory: ~/Code/AzureLandingZone/platform/management
  keepass:
    database: ~/Documents/KeePassXC/Automation.kdbx
    entry: Azure/Terraform/Terraform Service Principal
    authentication: kwallet
```

The launcher uses safe YAML loading, detects duplicate keys and validates configuration. There is no deployment selection menu. Check the file before launch, especially when selecting an alternative with `--config`.

- `authentication: kwallet` uses `secret-tool` with the attributes above.
- `authentication: interactive` explicitly requests the database password at launch. A KWallet failure never selects this mode automatically. Both modes use the same configured Entra identity.

For example, to select a different YAML file, replace the illustrative path with the reviewed private configuration file. This example shows the syntax only.

```sh
python3 ~/Code/Private/Python/Azure --config "$HOME/path/to/alternative.yaml" --verbose
```

## Start an authenticated session

Before retrieving secrets, the launcher checks the inherited environment. It rejects session creation if any of the following settings are present. A trailing `*` matches every variable with that prefix, including the prefix itself.

| Inherited settings | Reason for rejection |
| --- | --- |
| `ARM_*` | Existing identity, subscription or authentication settings could conflict with the selected deployment. |
| `TF_LOG*` | Inherited logging options could expose sensitive diagnostics. |
| `TF_CLI_ARGS*` | Global or command-specific arguments could change Terraform behavior. |
| `TF_WORKSPACE` | An inherited workspace could select a different state. |
| `TF_DATA_DIR` | An alternate data directory could reuse unexpected backend metadata. |

If rejected, review the source of the settings without displaying values and start from a clean parent environment. The launcher supplies its own ARM settings only after these checks.

From a clean owner workstation terminal, launch the Python directory entry point.

```sh
python3 ~/Code/Private/Python/Azure --verbose
```

Python passes the database password to `keepassxc-cli` through standard input and captures the entry attributes without displaying them. The authenticated child Bash shell skips normal profile and RC files. Check that the working directory matches the approved deployment before any Terraform command.

| Child environment | Source or purpose |
| --- | --- |
| `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET` | KeePassXC entry username and password |
| `ARM_TENANT_ID`, `ARM_SUBSCRIPTION_ID` | Configured tenant and Development target |
| `ARM_USE_AZUREAD=true` | Use Entra authorization for the Blob backend |
| `ARM_USE_CLI=false`, `ARM_USE_MSI=false`, `ARM_USE_OIDC=false` | Disable CLI, managed identity and OIDC selection for this session |

Avoid unrelated commands, environment dumps, debugging and background jobs. Child processes inherit credentials and may retain them beyond the life of the shell.

### Konsole profile

Use a separate profile to make the authenticated terminal easy to recognize. Configure it in the owner's desktop session.

| Setting | Value |
| --- | --- |
| Profile name and tab title | Azure - Terraform |
| Command | `/usr/bin/python3 $HOME/Code/Private/Python/Azure --verbose` |
| Initial directory | `$HOME` |
| Start in same directory as current session | Disabled |
| Start in same container as current session | Disabled |
| Always start in container | None |
| Tab color | RGB 128,128,255 (`#8080FF`) |

Use a separate color scheme with the same `#8080FF` default foreground. Leave Terraform's ANSI colors intact. The title and colors are visual reminders. They cannot verify the identity, directory or permissions.

## Owner validation record

**Do not replay these commands from this documentation worktree.** It lacks the exact tested configuration. The owner ran the following sequence from the workstation's `platform/management` root with AzureRM 4.81.0. The commands are recorded for review. Any future use requires fresh approval and verification of the configuration, backend ownership, state key, workspace, provider lock file and absence of conflicting sessions.

```sh
terraform init -reconfigure -input=false -lockfile=readonly
terraform validate
terraform plan -input=false
```

Initialization reconfigures local backend settings without requesting state migration. The read-only flag applies to the provider dependency lock file. It does not make the backend read-only. Validation checks configuration. The plan exercises authenticated access and can acquire a remote state lock. Keep locking enabled and review each result before continuing.

| Owner check | Observed result |
| --- | --- |
| Python and KWallet authentication | PASS |
| Initialization and validation | PASS |
| Remote state lock acquisition and release | PASS |
| Non-deploying plan | PASS, `1 to add, 0 to change, 0 to destroy` |
| Proposed resource group | `rg-security-test` in `eastus2` |
| Parent-shell isolation after exit | PASS |

No apply or state migration occurred. The proposed resource was not created by the plan. Do not treat these counts as a prediction for another revision.

### End the session

Finish trusted work and ensure no child jobs remain. Leave the authenticated shell.

```sh
exit
```

In the original parent Bash shell, check exported variable **names** only. A Konsole profile that runs the launcher directly may close when it exits. Use a launch from a parent shell when verifying inheritance.

```bash
compgen -e | grep '^ARM_'
```

The verified clean parent produced no output. This check cannot establish memory erasure or revoke credentials inherited by a still-running process.

## Troubleshooting

| Symptom | Safe next check |
| --- | --- |
| Startup rejects configuration or inherited settings | Review the selected file, duplicate keys, indentation and working directory. Start from a clean parent. Avoid printing environment values or bypassing validation. |
| Wallet lookup or database check fails | Confirm the active KDE session, wallet unlock, provider, lookup attributes, filename and file ownership. Stop on failure. Change unlock mode only by deliberate configuration. |
| Database opens but entry retrieval fails | Verify the group path and entry title privately. Check field mapping without revealing either value. |
| Resource access fails | Check tenant, application identity, expiry and Development scope. Do not broaden permissions to diagnose a mismatch. |
| Initialization or locking fails | Check the Management backend pairing, container role, Entra mode and competing operations independently. Do not force-unlock, disable locking or switch keys to bypass an error. |
| Unexpected plan or residual variable names | Stop. Review the tested revision, parent environment and session boundaries. Report sanitized findings before retrying. |

## Credential lifecycle and recovery

The client secret named `terraform-local-auth` expires **June 18, 2027 at 21:22:40 UTC**. Rotation is planned for **May 19, 2027**. The lead time allows verification before expiration. With separate owner authorization, update the protected entry, verify a fresh session and confirm dependent access before retiring the old credential. Updating the entry does not itself change the database password stored in KWallet. Rotation remains planned.

Synology DiskStation backup and independent recovery verification are deferred. Recoverability, removal of duplicate credentials and deletion of any earlier plaintext password files remain unverified. Preserve existing material pending an authorized recovery and cleanup procedure.

See the [ALZ-17 validation report](../reports/ALZ-17/validation-report.md) for the distinction between owner observations and repository documentation checks.
