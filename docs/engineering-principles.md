# Engineering Principles

This document defines the engineering standards used throughout the Azure Landing Zone project. These principles promote consistency, readability, maintainability, and long-term sustainability.

Engineering principles describe **how** infrastructure is built. Architectural decisions are documented separately in `architecture.md`.

---

## Code Documentation

Comments should explain **why**, not **what**.

Prefer comments that document:

- Architectural decisions
- Design rationale
- Assumptions
- Constraints
- Non-obvious behavior

Avoid comments that merely restate what the Terraform configuration already expresses.

Good comments provide context that cannot be inferred directly from the code.

### Good Examples

```hcl
# Explicitly specify the Management subscription to prevent
# accidental deployment to the active Azure CLI subscription.
provider "azurerm" {
  features {}

  subscription_id = var.management_subscription_id
}
```

```hcl
# Storage Account names must be globally unique.
name = var.storage_account_name
```

### Avoid

```hcl
# Create a Resource Group.
resource "azurerm_resource_group" "backend" {
```

```hcl
# Set the location.
location = var.location
```

---

## Configuration Management

Separate Terraform configuration from environment-specific values.

Terraform configuration defines the desired infrastructure. Environment-specific values should be supplied through variables, local configuration files, or the deployment pipeline.

Examples include:

- Subscription IDs
- Resource names
- Regions
- Environment-specific settings

Avoid hard-coding environment-specific values directly in Terraform configuration.

Follow these patterns consistently:

- Commit example/template files (for example, `terraform.tfvars.example` and `backend.tf.example`).
- Keep environment-specific files local or provide them through the CI/CD pipeline.
- Never commit secrets, credentials, or Terraform state.
- Protect local backend configuration, variable files, saved plans, state files, and authentication tokens from unauthorized access or disclosure.
- Use approved authentication mechanisms and least-privilege permissions.

---

## Secret Management

Use Azure Key Vault for centralized storage and retrieval of credentials and secrets.

Follow these principles:

- Manage Azure Key Vault infrastructure through Terraform.
- Manage secret values independently of Terraform to prevent their inclusion in Terraform state.
- Use Azure RBAC for authorization.
- Grant identities only the permissions required for their responsibilities.
- Prefer Managed Identity or Workload Identity Federation for automated secret retrieval where supported.
- Restrict network access to authorized clients.
- Never expose secret values in source code, configuration files, command output, logs, or documentation.
- Use non-sensitive dummy secrets when validating secret storage and retrieval.
- Obtain explicit project owner authorization before modifying credentials, permissions, or secret protection settings.

---

## Resource References

- When a Terraform resource depends on another managed resource, reference the managed resource rather than repeating its input variables.
- Prefer Terraform resource attributes (for example, `.id` or `.name`) over manually constructing Azure resource identifiers whenever possible.

Referencing managed resources makes dependencies explicit, improves readability, and reduces the risk of configuration drift.

### Good

```hcl
resource_group_name = azurerm_resource_group.backend.name
location            = azurerm_resource_group.backend.location
```

### Avoid

```hcl
resource_group_name = var.resource_group_name
location            = var.location
```

---

## CI/CD Authentication

Prefer passwordless workload identity for CI/CD authentication.

GitHub Actions should authenticate to Azure using Microsoft Entra Workload Identity Federation with OpenID Connect (OIDC) when supported.

Follow these principles:

- Do not use long-lived Azure client secrets when OIDC federation is available.
- Do not use App Service publish profiles as the primary deployment authentication mechanism when Azure RBAC and OIDC can be used.
- Restrict federated trust to the intended GitHub repository and deployment environment.
- Include immutable GitHub repository owner and repository IDs in the federated subject to protect against name reuse. Verify the exact subject after repository or owner renames because the subject also includes names.
- Grant deployment identities only the Azure RBAC permissions required for their responsibility.
- Manage workload identity and federated credential infrastructure using Terraform.
- Keep authentication infrastructure independent from application hosting infrastructure when they have separate lifecycles.

---

## Development Environment

Use Docker Sandbox `alz` for Codex-assisted development. Keep workstation credentials outside the sandbox. Run every Terraform command exclusively on the host, including initialization, formatting, validation, planning and authorized deployment. Use KeePassXC and KWallet only when authentication is required.

Verify applicable tools and access before use. Check providers, authentication and backend access on the host. ALZ-16 is closed. The owner [recreated `alz`](reports/ALZ-16/sandbox-recreation-validation.md) with the shared workspace retained. A cache-free kit build, effective network isolation and stop/resume persistence remain unverified. Do not switch environments automatically or change sandbox configuration without authorization.

### Reproducibility and Isolation

- Maintain version-controlled, non-sensitive sandbox configuration and reproducible setup procedures.
- Document tool versions, dependencies, configuration, persistence, and lifecycle procedures.
- Use trusted software distribution sources and obtain approval before installing or upgrading tools.
- Restrict workspace and network access to approved resources and destinations.
- Recognize that changes to shared workspaces may affect persistent host files.
- Consult official vendor documentation for command syntax and behavior. Request local command output only when needed to establish environment-specific evidence or validate results; do not request command help output as a substitute for documentation.

### Owner-operated local Terraform

The [KeePassXC tutorial](tutorials/terraform-keepassxc-authentication.md) documents the verified Python launcher and session checks.

The retired `alz-17` sandbox supported documentation only. [Decision 016](architecture.md#decision-016) records the owner's temporary Development plan in `platform/management`. That verification grants no deployment authority or ALZ-16 readiness.

- Keep YAML settings non-secret. Use the dedicated KeePassXC Automation database with KWallet. Never switch unlock methods automatically.
- Restrict service principal credentials to the Python-launched shell and trusted children. Avoid tracing, terminal capture and persistent exports. End child sessions and check isolation without printing values.
- Track expiration and rotate before expiry under owner authorization. Keep secrets out of reports, Terraform configuration and state.
- Verify each target independently of the backend and state key. Preserve locking. The container role can modify multiple states. Decision 016 covered the Management backend and temporary Development key only, without apply or migration.

### Authentication and Azure Discovery

- Protect authentication tokens and credentials using approved mechanisms. Keep sensitive configuration outside version control and avoid exposing credentials in command output or reports.
- Verify effective permissions and subscription targeting before Azure operations.
- Initially restrict Azure MCP Server to read-only discovery using supported read-only configuration and least-privilege Azure RBAC. Verify both controls; read-only tool configuration alone is not an authorization boundary.
- Separate discovery and deployment identities where practical. Do not grant additional permissions without explicit project owner authorization.
- Preserve existing Azure infrastructure and Terraform state during readiness validation. Do not perform persistent infrastructure changes, destructive operations, or operations with financial consequences without explicit authorization.

Follow the execution and authorization requirements in `AGENTS.md`. Document sandbox configuration and lifecycle procedures in `docs/docker-sandbox.md`.

---

## Validation & Deployment

Validate infrastructure before deployment.

For infrastructure changes, the owner runs the Terraform steps on the host.

1. Implement the change.
2. Run `terraform fmt`.
3. Run `terraform validate`.
4. Run and review `terraform plan` in the affected deployment root.
5. Obtain explicit project owner authorization before applying persistent infrastructure changes.
6. Apply the approved change with `terraform apply` when appropriate.
7. Verify deployed resources and run a follow-up plan when applicable to confirm the expected state.

Infrastructure should never be applied without reviewing the execution plan. Verify the target subscription, identity, backend, and deployment root. Review replacements, deletions, security implications, disruption, costs, and recovery considerations. Plan approval is not deployment authorization. Do not apply infrastructure solely to validate documentation changes.

When introducing a new implementation pattern, validate it with a single representative resource before applying the same pattern more broadly. Once the implementation has been verified and `terraform plan` reports no changes, the pattern may be repeated for similar resources.

---

## Git Workflow

All implementation work should be performed using feature branches. Follow the approval checkpoints and Git operation boundaries in `AGENTS.md`. The project owner executes Git operations that modify repository state; agents may perform read-only inspection.

Implementation workflow:

1. Establish and approve the Jira work item.
2. Create the Git feature branch using the confirmed naming convention.
3. Review relevant documentation and prepare approved documentation changes before implementation where applicable.
4. Implement approved changes incrementally.
5. Validate and review each meaningful increment.
6. Commit each approved logical change using a clear work-item-prefixed message (for example, `ALZ-16: Describe change`).
7. Push the feature branch to GitHub.
8. Create and review a pull request with Summary, Changes, and Validation sections.
9. Merge the approved pull request into `main`.
10. Synchronize the local repository, verify its state, and perform approved branch cleanup.
11. Create Git tags for significant project milestones when appropriate and authorized.
12. Record verified completion in Jira and close the work item after owner acceptance.

Commit messages should clearly describe the purpose of the change rather than the files modified. Existing descriptive prefixes (for example, `Docs:`, `Fix:`, or `Refactor:`) for non-feature commits require confirmation before use under the standardized workflow.

---

## Jira Workflow

Every work item should be planned before execution. Jira is the authoritative source for work-item requirements and acceptance criteria.

Select the applicable workflow defined in `AGENTS.md`: technical research, technical experimentation, or implementation. Obtain approval before expanding scope or moving between workflows.

Each Jira work item should include:

- **Objective** – Defines the purpose and desired outcome.
- **Scope** – Establishes the boundaries of the work.
- **Requirements** – Defines what must be satisfied.
- **Acceptance Criteria** – Specifies the conditions required for completion.
- **Constraints** – Records applicable limitations and authorization boundaries.
- **Deliverables** – Identifies expected outputs.
- **Out of Scope** – Identifies work intentionally excluded.

Record investigation findings, implementation instructions, approvals, review findings, corrective actions, validation results, and decisions in work-item comments as applicable.

Well-defined Jira work items reduce scope creep, improve consistency, and establish clear expectations before execution begins.

---

## Documentation

Documentation should evolve with the implementation. Architectural decisions, engineering practices, and module documentation should be updated as features are implemented. Approve relevant documentation and standards before dependent implementation. Reconcile documented procedures with verified implementation results before task completion. Distinguish intended configuration from validated configuration.

The repository should include:

- Project documentation
- Architecture documentation
- Engineering principles
- Module-specific README files
- `AGENTS.md`
- `docs/project-instructions.md`
- `docs/docker-sandbox.md` for sandbox requirements and readiness
- `docs/tutorials/` as the standard directory for implementation tutorials

Keep ChatGPT project sources synchronized with approved repository documentation. Changes to agent and project instructions require project owner approval. Preserve the master agent template unchanged. Follow `AGENTS.md` for documentation review, reporting, and historical record maintenance.

### Engineering Reports

Retain approved engineering reports as permanent, version-controlled project records.

Organize reports by work-item identifier under `docs/reports/`.

Follow these conventions:

- Use Markdown for all engineering reports.
- Use lowercase, hyphen-separated filenames.
- Do not repeat the work-item identifier in report filenames.
- Create only reports applicable to the selected development workflow.
- Obtain project owner approval before committing reports.
- Preserve significant findings, decisions, rationale, approvals, and validation evidence.
- Exclude credentials, secrets, and sensitive information.
- Preserve approved historical reports.
- Reference approved reports in the corresponding Jira work item.
- Use approved reports as source material when preparing implementation tutorials.

Maintain an engineering report index named `README.md` within each work-item reports directory.

The index establishes the recommended reading order, provides relative links to the reports, and identifies their purpose, workflow stage, implementation increment, status, and dependencies.

Maintain the index alongside the engineering reports and obtain project owner approval before committing changes.

Follow `AGENTS.md` for detailed reporting requirements, standard filenames, retention policies, and approval procedures.

Engineering reports document work-item-specific activities and evidence. Implementation tutorials explain technical concepts, implementation procedures, and lessons learned to support repeatable learning.

### Module Documentation

Each Terraform root module should include a `README.md`.

Every module README should follow the standard structure:

- Introductory purpose description
- Resources
- Prerequisites
- Deployment
- Terraform State

Module documentation should describe the module's responsibilities, deployment process, and Terraform state management while maintaining a consistent format across the repository.

### Variable Documentation

Terraform variable descriptions should use consistent wording and formatting throughout the repository.

Follow these conventions:

- Capitalize official Azure resource and service names using Microsoft terminology.
- Capitalize Azure Landing Zone subscription names (Management, Connectivity, and Development).
- Capitalize Subscription in Terraform variable descriptions.
- Use lowercase for general terms that are not official Azure names.
- Use consistent wording for similar variables.
- Prefer concise descriptions that describe the purpose of the variable rather than its implementation.

Examples:

```hcl
description = "Azure Subscription ID used for the Management Subscription."

description = "Name of the Resource Group used for monitoring resources."

description = "Azure region where monitoring resources are deployed."

description = "Name of the Management Subscription Activity Log Diagnostic Setting."
```

### Subscription Variable Naming

Terraform variables that identify Azure subscriptions should use consistent naming based on the responsibilities of the deployment.

- Use subscription-specific variable names when referencing a designated Azure Landing Zone subscription.
- Use `target_subscription_id` when a deployment is intentionally designed to target different subscriptions.
- Configure the AzureRM provider using the appropriate subscription variable.
- Keep subscription selection configurable without modifying Terraform configuration.
- Preserve existing subscription-specific variable names unless a change is explicitly approved.

Examples:

| Variable | Purpose |
|---|---|
| `management_subscription_id` | Identifies the Management subscription. |
| `connectivity_subscription_id` | Identifies the Connectivity subscription. |
| `development_subscription_id` | Identifies the Development subscription. |
| `target_subscription_id` | Identifies the target subscription for a deployment that supports multiple subscriptions. |

### Root Module Initialization

Create new Terraform root modules using the following workflow:

1. Create the module directory.
2. Create the standard Terraform files:
   - `backend.tf.example`
   - `main.tf`
   - `outputs.tf`
   - `providers.tf`
   - `README.md`
   - `terraform.tfvars.example`
   - `variables.tf`
   - `versions.tf`
3. Populate:
   - `README.md`
   - `backend.tf.example`
   - `versions.tf`
   - `providers.tf`
   - `variables.tf`
   - `terraform.tfvars.example`
4. Copy:
   - `backend.tf.example` → `backend.tf`
   - `terraform.tfvars.example` → `terraform.tfvars`
5. Populate the local configuration files with environment-specific values.
6. On the host, verify the authorized session, target subscription, authentication and backend configuration, then initialize the Terraform working directory.

   ```bash
   terraform init
   ```

7. Begin implementing the infrastructure one representative resource or implementation pattern at a time.
8. Validate changes using:

   ```bash
   terraform fmt
   terraform validate
   terraform plan
   ```

This workflow establishes a consistent foundation for every Terraform root module before infrastructure implementation begins.
