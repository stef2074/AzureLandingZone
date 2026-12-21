# Azure Landing Zone

This repository contains the Terraform code used to deploy an Azure Landing Zone following Microsoft's Cloud Adoption Framework (CAF).

The project is being developed incrementally, with each feature implemented, documented, tested, and version controlled before moving to the next phase.

## Objectives

- Build an Azure Landing Zone using Terraform.
- Follow Infrastructure as Code (IaC) best practices.
- Implement Microsoft's Cloud Adoption Framework.
- Deploy all infrastructure through Terraform.
- Maintain a secure, modular, and reusable codebase.

## Current Status

**Note**

This repository is under active development. Features are implemented incrementally using feature branches, peer review, and documented engineering practices.

### Completed

- Bootstrap Terraform backend
- Azure Storage remote state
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

### In Progress

- Standardized development workflow and integration readiness (ALZ-16), including the dedicated Docker Sandbox, Terraform, Azure CLI, Azure MCP Server, and Jira and GitHub integration.
- [Local Terraform authentication documentation](docs/reports/ALZ-17/README.md) (ALZ-17). The owner verified local authentication and planning. Documentation awaits final review and acceptance.
- Centralized Azure Key Vault (ALZ-18)

### Planned
- JobAssistant GitHub Actions CI/CD deployment workflow
- Shared Services
- Governance

## Repository Structure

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
- Azure MCP Server (configuration pending)

## Documentation

Project documentation:

- [Architecture](docs/architecture.md)
- [Local Terraform authentication with KeePassXC](docs/tutorials/terraform-keepassxc-authentication.md)
- [Engineering Principles](docs/engineering-principles.md)
- [ChatGPT Project Instructions](docs/project-instructions.md)
- [Agent Instructions](AGENTS.md)
- [Docker Sandbox](docs/docker-sandbox.md) (documentation in preparation)

Approved engineering reports are retained as permanent, version-controlled project records under `docs/reports/<WORK-ITEM-ID>/`. These reports preserve repository findings, implementation plans, technical decisions, validation evidence, and implementation results. Follow the reporting conventions established in `AGENTS.md` and `docs/engineering-principles.md`.

Each deployment module also contains its own README describing its purpose, prerequisites, and deployment process.

## Development Workflow

Jira is the source of truth for work items, and GitHub is the source of truth for repository content. ChatGPT supports planning and review; Codex supports approved implementation. Follow `AGENTS.md` for research, experimentation, implementation, authorization, and validation requirements.

Standard development execution requires the dedicated Docker Sandbox named `alz`, associated with the AzureLandingZone repository. Sandbox tooling, authentication, network access, and remote state access remain pending configuration and verification. Azure MCP Server is initially restricted to read-only Azure discovery with least-privilege Azure RBAC. Do not automatically fall back to host execution.

ALZ-17 uses `alz-17` for documentation only. Under [Decision 016](docs/architecture.md#decision-016), the owner used Konsole and a YAML-configured Python launcher with KWallet and KeePassXC to authenticate a dedicated Microsoft Entra service principal. The verified scope ends at a non-deploying plan for temporary Development in `platform/management`. This grants no general host fallback or sandbox Azure access.

The project owner performs state-changing Git operations and authorizes persistent infrastructure changes. Implementation work uses feature branches, logical commits, pull request review, post-merge synchronization, and Jira completion reporting.

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for details.
