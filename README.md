# Azure Landing Zone

This repository contains the Terraform code used to deploy an Azure Landing Zone following Microsoft's Cloud Adoption Framework (CAF).

The project is being developed incrementally, with each feature implemented, documented, tested, and version controlled before moving to the next phase.

## Objectives

- Build an Azure Landing Zone using Terraform.
- Follow Infrastructure as Code (IaC) best practices.
- Implement Microsoft's Cloud Adoption Framework.
- Deploy all infrastructure through Terraform.
- Maintain a secure, modular, and reusable codebase.

## Architecture

The [Management Group hierarchy](management-groups/README.md) separates shared platform services from workloads. Each leaf group contains the corresponding subscription.

```text
Tenant Root
├── Platform
│   ├── Management → Management subscription
│   └── Connectivity → Connectivity subscription
└── Landing Zones
    └── Development → Development subscription
```

- **Management** hosts the [Azure Storage backend](bootstrap/README.md) and [Log Analytics Workspace](platform/monitoring/README.md) for Activity Logs from all three subscriptions. The [Platform Management root](platform/management/README.md) manages the existing `rg-security` and calls the [Key Vault module](modules/key-vault/README.md) for `kv-alz-security`. The vault and vault-scoped owner assignment are deployed.
- **Connectivity** provides the [hub Virtual Network](platform/connectivity/README.md), GatewaySubnet and Shared Services subnet with a Network Security Group and Route Table.

### Development Landing Zone and JobAssistant

The [Development network](landing-zones/development/README.md) includes a spoke VNet, subnet, associated Network Security Group and Route Table, and both directions of hub peering.

[JobAssistant hosting](applications/jobassistant/development/README.md) runs a Linux Web App on an App Service Plan. Diagnostics flow to Management Log Analytics. The application manages SQLite migrations and persists its database under `/home/data` on one instance. A [separate GitHub OIDC deployment](applications/jobassistant/github-oidc/README.md) provides the federated Entra identity and scoped deployment permissions. The application repository's CI/CD workflow status remains unverified.

### Terraform deployments and state

Bootstrap created the Management storage backend using initial local state. The [state strategy](docs/architecture.md#terraform-state-strategy) separates eight roots across bootstrap, Management Groups, three platform roots, Development networking and two JobAssistant roots. Platform Management uses `platform-management.tfstate` for direct Management deployment.

## Current Status

The approved order is **ALZ-21 → ALZ-16 → ALZ-18**. Jira recorded ALZ-21 as To Do at analysis while documentation work progressed through owner review. Broader items ALZ-1 through ALZ-5 remain To Do independently of the completed tasks below.

### Completed

ALZ-6 through ALZ-17 are Done.

- Bootstrap Terraform backend and Azure Storage remote state
- Project architecture documentation
- Engineering principles
- Repository structure
- Azure Management Group hierarchy
- Azure subscription placement
- Platform Connectivity
- Monitoring Foundation
- Development Landing Zone
- JobAssistant App Service infrastructure and centralized logging
- JobAssistant GitHub Actions OIDC authentication (ALZ-13)
- Immutable GitHub OIDC identifiers (ALZ-14)
- JobAssistant SQLite persistence (ALZ-15)
- Standardized development workflow and integration readiness (ALZ-16), including sandbox reproducibility, Azure MCP discovery and Jira and GitHub capabilities.
- [Host Terraform authentication with KeePassXC and KWallet](docs/reports/ALZ-17/README.md) (ALZ-17)

### In Progress

- [Centralized Azure Key Vault](docs/reports/ALZ-18/implementation-plan.md) (ALZ-18). The owner accepted the Management implementation. ALZ-18 remains open for documentation approval and task completion.

### Planned

- Shared Services
- Governance

## Repository Structure

The tree includes intended directories. `scripts/` and `shared/` have no tracked implementations yet.

```text
AzureLandingZone/
├── AGENTS.md              Agent instructions
├── applications/          Application workload deployments
│   └── jobassistant/
│       ├── development/    JobAssistant Development infrastructure
│       └── github-oidc/    JobAssistant GitHub Actions OIDC authentication
├── bootstrap/             Terraform backend bootstrap
├── docs/                  Architecture and engineering documentation
│   ├── reports/           Work-item engineering reports
│   └── tutorials/         Implementation tutorials
├── landing-zones/         Landing Zone deployments
│   └── development/       Development Landing Zone
├── management-groups/     Management Group hierarchy
├── modules/               Reusable Terraform modules
│   └── key-vault/         Azure Key Vault
├── platform/              Platform infrastructure
│   ├── connectivity/      Hub networking
│   ├── management/        Shared management resources
│   └── monitoring/        Centralized monitoring foundation
├── scripts/               Automation scripts
└── shared/                Shared configuration
```

## Technologies

- Terraform
- Python
- YAML
- KeePassXC
- KWallet
- Microsoft Azure
- Azure CLI
- Microsoft Entra ID
- Git
- GitHub
- GitHub Actions
- Jira

Development tools:

- Docker Sandboxes
- Codex
- Azure MCP Server (host-side read-only discovery via `alz-azure`)

## Documentation

Project documentation:

- [Architecture](docs/architecture.md)
- [Deploy Azure Key Vault to Management](docs/tutorials/management-key-vault-deployment.md)
- [Local Terraform authentication with KeePassXC](docs/tutorials/terraform-keepassxc-authentication.md)
- [Engineering Principles](docs/engineering-principles.md)
- [ChatGPT Project Instructions](docs/project-instructions.md)
- [Agent Instructions](AGENTS.md)
- [Docker Sandbox responsibilities and readiness](docs/docker-sandbox.md)

Approved engineering reports are retained as permanent, version-controlled project records under `docs/reports/<WORK-ITEM-ID>/`. These reports preserve repository findings, implementation plans, technical decisions, validation evidence, and implementation results. Follow the reporting conventions established in `AGENTS.md` and `docs/engineering-principles.md`.

Each deployment module also contains its own README describing its purpose, prerequisites, and deployment process.

## Development Workflow

Jira is the source of truth for work items, and GitHub is the source of truth for repository content. ChatGPT supports planning and review; Codex supports approved implementation. Follow `AGENTS.md` for research, experimentation, implementation, authorization, and validation requirements.

Register `alz-azure` on the host before creating the `alz` sandbox. The `postCreate` hook in [sbxenv.yaml](sbxenv.yaml) automatically loads that registration. Azure MCP runs on the host with separate Reader credentials.

[Post-closure validation](docs/reports/ALZ-16/sandbox-recreation-validation.md) confirmed successful recreation with the repository workspace retained. Codex CLI 0.180.0, Git 2.47.3 and Azure CLI 2.94.1 were operational. Neither `terraform` nor `azmcp` was on the sandbox `PATH`. Codex discovered Management, Connectivity and Development through MCP. Cache-free kit building, effective network isolation and stop/resume persistence remain unverified. See the [earlier MCP inventory](docs/reports/ALZ-16/mcp-validation-report.md) for resource group and resource discovery.

The owner runs Terraform exclusively on the host. Use KeePassXC and KWallet only when authentication is required. This policy takes precedence over older deployment instructions. [Decision 016](docs/architecture.md#decision-016) records verification through a temporary Development plan in `platform/management` with the Management backend. That check involved no apply or migration. The owner subsequently verified Management authentication and RBAC for the [ALZ-18 deployment](docs/reports/ALZ-18/key-vault-implementation.md). Other deployments require their own verification and approval.

The project owner performs state-changing Git operations and authorizes persistent infrastructure changes. Implementation work uses feature branches, logical commits, pull request review, post-merge synchronization, and Jira completion reporting.

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for details.
