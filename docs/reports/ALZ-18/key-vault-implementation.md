# ALZ-18 — Key Vault implementation

Workflow C, Stage 4. The [approved plan](implementation-plan.md) and D01–D19 govern all increments. The owner confirmed the SS-Ultra foundation checks and requested continued implementation without deployment or commits.

## Development review results

The owner reported successful initialization, AzureRM 4.81.0, the default workspace, successful Terraform validation, a no-change foundation plan and successful state locking on SS-Ultra. These results cover the empty foundation only. The owner did not report the data directory used. Keep backend metadata private and verify the directory and backend before the next authenticated plan.

### Resource Group — 2026-12-19 UTC

In the direct sandbox checkout at `fdfedb7`, Codex added only `azurerm_resource_group.security` to `platform/management/main.tf` using the required name and location inputs (D02). From the Management root, Terraform 1.17.3 passed `terraform fmt -check main.tf` and `terraform validate -no-color`. The scoped `git diff --check` passed. The existing lock and private configuration files were left unchanged. No Azure commands, plan, deployment or commit by Codex.

The Development plan for this increment awaits owner review under §13. Expect only the new group in eastus2, with no changes or deletions. Vault integration, owner RBAC and D19 checks remain pending.

## Temporary exception accepted by the project owner

For the Key Vault work only, the owner may run the reviewed authenticated Terraform procedure on SS-Ultra using the existing Azure CLI session. This overrides the sandbox execution location in AGENTS.md and plan §14A for this work. Codex development stays in Docker Sandbox `alz`. Scope ends at the Development plan review or earlier withdrawal. No permanent Management deployment, apply, destroy, credential transfer, new identity, permission change, migration, unlock, purge or Git write.

The credential assessment (local-only `docs/reports/ALZ-16/ALZ-16-terraform-credential-assessment.md`) explains why proxy header substitution cannot supply Terraform's local CLI session. [2B](local-configuration-report.md) verified the private pair. [2C](remote-state-readiness.md) saw no current or retained state. Neither proves Terraform access or reserves the key. ALZ-16 remains open.

The host identity can exercise real privileges. Review code and provider provenance first. Use a private Bash terminal without tracing, capture or debug logging. Keep CLI credentials, caches, metadata and plans outside the shared checkout. Share only sanitized summaries. Keep locking enabled. Initialization can create backend metadata, download executable providers and generate a lock file. State operations may create empty state or acquire leases. Obtain owner clearance for those effects before execution. Stop on any failure, unexpected change, identity mismatch or incomplete evidence.

## Starting evidence

Direct sandbox checkout at `/home/stef/Code/AzureLandingZone`, Git 2.47.3, HEAD `fdfedb7`, branch `feature/ALZ-17-deploy-centralized-key-vault`. Existing untracked ALZ-16 reports and sbxenv.yaml preserved. Management main and outputs empty, private files present and ignored, no root cache or lock observed. Only this record and [index](README.md) changed. Existing Codex session permits local edits without interactive approval. Project authorization still applies. No host access by Codex. Recorded host baseline Terraform 1.17.3 and Azure CLI 2.94.1 requires confirmation.

## SS-Ultra owner readiness

Run one step at a time in the same Bash session. Start in the matching repository. Confirm host, branch, revision, intended changes and approved tool paths. Review any override names privately before proceeding. Require no conflicting Terraform, ARM or Azure authentication overrides, CLI configuration, provider mirrors, local state, workspace selection, saved plans or concurrent operators. Review the two private files locally against §12 and 2B. Never source HCL.

```bash
hostname
cd "$(git rev-parse --show-toplevel)/platform/management"
pwd
git --no-optional-locks status --short --branch
git rev-parse HEAD
git check-ignore backend.tf terraform.tfvars review.tfplan
ls -la
type -a terraform az python3 less
compgen -e | grep -E '^(TF_|ARM_|AZURE_|AZCOPY_)' || true
ls -ld ~/.terraformrc ~/.terraform.d/credentials.tfrc.json 2>/dev/null || true
terraform version
az version
az cloud show --query name -o tsv
az account show --query '{tenant:tenantId,subscription:id,type:user.type,state:state}' -o table
umask 077
set -u -o pipefail
read -rp 'Verified Development subscription ID: ' TARGET
read -rp 'Verified Management subscription ID: ' MGMT
read -rp 'Verified Management storage resource group: ' BACKEND_RG
read -rp 'Verified deployer object ID: ' DEPLOYER
STORAGE=stlandingzonetfstate001
STATE_KEY=platform-management-development.tfstate
RG=rg-security-test
VAULT=kv-alz-test
test -n "${TARGET:?}" && test "$TARGET" != "${MGMT:?}" && test -n "${BACKEND_RG:?}" && test -n "${DEPLOYER:?}"
az account show --subscription "$TARGET" --query '[name,id,tenantId,state]' -o tsv
az account show --subscription "$MGMT" --query '[name,id,tenantId,state]' -o tsv
az storage account show --subscription "$MGMT" -g "$BACKEND_RG" -n "$STORAGE" --query primaryEndpoints.blob -o tsv
az storage container show --subscription "$MGMT" --account-name "$STORAGE" --name tfstate --auth-mode login --query name -o tsv
```

Require AzureCloud, intended CLI user and tenant, enabled subscriptions and the exact account endpoint. Verify effective Blob read/list/write/lease rights, target RBAC including inherited restrictions, approved owner ID and current IPv4, policies, locks, region, costs, network and provider acquisition. Confirm applicable ALZ-16 prerequisites from existing evidence. Stop on gaps. Run [§14A](implementation-plan.md#a-readiness-and-ownership-gate) from `az role assignment list` through the name availability POST. Require Registered, absent group, no active or deleted match and global availability. Check both subscriptions for vault conflicts.

```bash
az keyvault list --subscription "$MGMT" --query "[?name=='$VAULT'].name" -o tsv
az keyvault list-deleted --subscription "$MGMT" --query "[?name=='$VAULT'].name" -o tsv
PRIVATE=$(mktemp -d "$HOME/.alz18.XXXXXXXX")
test -d "${PRIVATE:?}" && export TF_DATA_DIR="$PRIVATE/data"
```

Confirm the private directory is outside all shared mounts. Repeat the following metadata check immediately before initialization and every plan. Use a fresh file each time. Require a successful complete listing, empty continuation and zero entries plus false existence at first use. Later reconcile every entry with owner activity and verify no active lease. Stop for unknown ownership, unexpected history or concurrent access.

```bash
inventory=$(mktemp "$PRIVATE/inventory.XXXXXXXX")
az rest --method get --resource https://storage.azure.com/ --headers x-ms-version=2024-08-04 "x-ms-date=$(LC_ALL=C date -u +%a,\ %d\ %b\ %Y\ %T\ GMT)" --url "https://$STORAGE.blob.core.windows.net/tfstate?restype=container&comp=list&prefix=$STATE_KEY&include=deleted,versions,snapshots,deletedwithversions" --output-file "$inventory" -o none
python3 - "$inventory" "$STATE_KEY" <<'PY'
import sys, xml.etree.ElementTree as ET
root = ET.parse(sys.argv[1]).getroot()
if root.findtext("Prefix") != sys.argv[2] or root.findtext("NextMarker") != "" or root.find("Blobs") is None:
    raise SystemExit("Stop for incomplete inventory")
for blob in root.find("Blobs"):
    print([blob.findtext(k) for k in ("Name","Deleted","VersionId","Snapshot","Properties/LeaseStatus","Properties/Last-Modified")])
print("Entries", len(root.find("Blobs")))
PY
az storage blob exists --auth-mode login --subscription "$MGMT" --account-name "$STORAGE" --container-name tfstate --name "$STATE_KEY" --query exists -o tsv
```

## Backend initialization and foundation check

Confirm installed backend support and owner acceptance of direct Entra Blob access via CLI. These non-secret initialization flags avoid implicit account key lookup. No backend file edit or fallback. Require Terraform >= 1.8.0 and compatible AzureRM 4.x.

```bash
terraform init -input=false -backend-config=use_cli=true -backend-config=use_azuread_auth=true
```

Stop on migration prompts or unexpected downloads. Before workspace or state access, verify only selected cached fields and compare them with backend.tf privately.

```bash
python3 - "$TF_DATA_DIR/terraform.tfstate" "$MGMT" "$BACKEND_RG" "$STORAGE" "$STATE_KEY" <<'PY'
import json, sys
with open(sys.argv[1]) as f:
    backend = json.load(f)["backend"]
cfg = backend["config"]
keys = ["subscription_id","resource_group_name","storage_account_name","container_name","key","use_cli","use_azuread_auth"]
if backend["type"] != "azurerm" or [cfg[k] for k in keys] != [*sys.argv[2:5],"tfstate",sys.argv[5],True,True]:
    raise SystemExit("Stop for backend mismatch")
print("Management backend and Development key verified")
PY
terraform workspace show
terraform providers
less .terraform.lock.hcl
terraform providers schema -json | less
terraform state list
terraform fmt -check
terraform validate
```

Require default workspace, only signed hashicorp/azurerm, reviewed lock hashes and selected version supporting §11 fields and safeguards. Check actual provider tenant and subscription independently before accepting plans. Require empty state. If absent, reconcile with Storage before proceeding. Never dismiss other errors. Return sanitized version, lock/schema, backend, workspace, state and validation results, UTC time and any failure stage.

## Owner plan procedure and review log

After fresh ownership checks use a unique label per review. Start with foundation. For module discovery repeat the same init with the same private directory and flags after reviewing the local child. Recheck cache, workspace, lock and schema. Include the module formatting check only once it exists.

```bash
terraform fmt -check
if test -d ../../modules/key-vault; then terraform fmt -check ../../modules/key-vault; fi
terraform validate
read -rp 'Unique review label: ' LABEL
PLAN="$PRIVATE/${LABEL:?}.tfplan"
[[ "$LABEL" =~ ^[a-zA-Z0-9_-]+$ && ! -e "$PLAN" ]] && terraform plan -input=false -detailed-exitcode -out="$PLAN"
result=$?
printf 'Plan exit %s\n' "$result"
if [[ "$result" == 0 || "$result" == 2 ]]; then terraform show "$PLAN"; fi
```

Run show only for a successful saved plan. Exit 1 or other errors stop review. Keep plans private and invalidate after any change. Supply sanitized action counts, addresses, output names, settings, unknowns and warnings only. Review every row before proceeding under §13. No applies between rows.

| Gate | Expected cumulative Development result | Observed |
| --- | --- | --- |
| Foundation | Exit 0, no changes | Owner reported no changes on SS-Ultra |
| Resource Group | Exit 2, one group in eastus2 | Pending |
| Reusable vault and root integration | Exit 2, two additions, §8 outputs and §12 temporary settings | Pending |
| Owner assignment | Exit 2, three additions including only the approved vault-scoped Key Vault Secrets Officer grant | Pending |

Reject changes, replacements, deletes, unexpected resources, secrets or unexplained unknowns. Verify seven days, purge protection off, standard SKU, RBAC, public access with Deny, None, one approved /32 and no subnets. Review identity, dependencies, policy and cost. Run [§14B D19](implementation-plan.md#b-initialization-and-incremental-validation) unsaved Development negative plans individually after positive checks, expecting the specific validation diagnostic each time. Only the foundation plan result has been reported.
