# Azure Landing Zone Architecture

## Overview

This project provisions an Azure Landing Zone using Terraform and follows Infrastructure as Code (IaC) principles. The goal is to build a modular, scalable, and maintainable Azure platform that aligns with Microsoft's Cloud Adoption Framework while remaining practical for a personal lab environment.

The repository is organized into independent deployment units. Each deployment owns a specific portion of the infrastructure and maintains its own Terraform state.

---

## Management Group Hierarchy

The following hierarchy records the documented initial design. Current deployed membership and hierarchy require verification against Azure.

```text
Tenant Root
├── Platform
│   ├── Management
│   └── Connectivity
└── Landing Zones
    └── Development
```

---

## Subscriptions

| Subscription | Purpose |
|---------------|---------|
| Management | Terraform state, monitoring, logging, shared platform services |
| Connectivity | Hub networking, Private DNS, routing, future Azure Firewall, VPN Gateway, and Azure Bastion |
| Development | Development workloads and spoke networking |

---

## Platform Management

The Management subscription hosts shared platform services that support the operation and security of the Azure Landing Zone.

### Centralized Azure Key Vault

Azure Key Vault provides centralized, secure storage and retrieval of credentials and secrets used by authorized platform services and automation.

The permanent deployment uses the following configuration:

| Setting | Configuration |
|---|---|
| Subscription | Management |
| Resource Group | `rg-security` |
| Azure region | East US 2 |
| SKU | Standard |
| Authorization | Azure RBAC |
| Soft delete | Enabled |
| Purge protection | Enabled |

Azure Key Vault infrastructure is managed through Terraform using a reusable module. Secret values are managed independently of Terraform to prevent their inclusion in Terraform state.

Access is restricted to authorized identities following the principle of least privilege.

The implementation is initially deployed and validated in the Development subscription using independent Terraform state. Purge protection is disabled for the temporary deployment to support authorized cleanup.

Following successful validation and approved cleanup, the permanent Azure Key Vault is deployed in the Management subscription using the same reusable Terraform configuration.

---

## Platform Connectivity

The Connectivity subscription hosts the Hub Virtual Network that provides the centralized networking foundation for the Azure Landing Zone. Workload virtual machines are hosted in Landing Zone subscriptions, not in the Connectivity subscription.

The intended network topology is hub-and-spoke, with workload Virtual Networks in their respective Landing Zone subscriptions. The Hub and Development Virtual Networks are in East US 2. Virtual Networks are regional resources; the availability zone placement of attached resources is determined separately. The existence of both Virtual Networks does not by itself establish peering or routing. Those configurations must be verified independently.

```text
Connectivity Subscription
└── Hub Virtual Network (10.100.0.0/16)
    ├── GatewaySubnet (10.100.0.0/24)
    └── SharedServicesSubnet (10.100.1.0/24)
```

The Hub Virtual Network uses the `10.100.0.0/16` address space.

The project intentionally standardizes on `/24` subnets for readability, operational simplicity, and future expansion. Although Azure commonly recommends a smaller subnet for `GatewaySubnet`, the available `/16` address space provides ample capacity, making a consistent addressing scheme more valuable than conserving IP addresses.

---

## Platform Monitoring

The Management subscription hosts the monitoring foundation for the Azure Landing Zone.

```text
Management Subscription
└── Monitoring
    ├── Resource Group
    ├── Log Analytics Workspace
    ├── Management Activity Logs
    ├── Connectivity Activity Logs
    └── Development Activity Logs
```

The monitoring deployment centralizes Activity Logs from the Management, Connectivity, and Development subscriptions into a shared Log Analytics Workspace. This foundation supports future monitoring, alerting, governance, and security capabilities.

---

## Development Environment

The intended ALZ development environment is a dedicated Docker Sandbox named `alz`, associated with the AzureLandingZone repository on the host. ALZ-16 establishes this environment; configuration and operational readiness remain pending verification.

```text
Host
├── AzureLandingZone repository (shared workspace)
└── Docker Sandbox: alz
    ├── Codex and Git
    ├── Terraform and Azure CLI
    │   └── Azure infrastructure and Management remote state
    └── Azure MCP Server
        └── Read-only Azure discovery
```

The diagram represents intended logical relationships, not a verified runtime configuration. The exact workspace sharing, persistence, network policy, tooling installation and authentication mechanisms will be determined during environment assessment and approved before configuration.

Terraform owns infrastructure deployment. Azure CLI supports authorized Azure operations and verification. Azure MCP Server provides initial read-only discovery across approved Azure subscriptions, subject to supported tools and effective Azure RBAC. Separate discovery and deployment identities where practical; read-only MCP configuration does not replace least-privilege RBAC.

Shared workspace changes may affect persistent host files. Host inspection and explicitly authorized sandbox lifecycle operations are permitted, but host-based development execution is not an automatic fallback. Existing Azure infrastructure and Terraform state must be preserved during readiness validation.

See `docs/engineering-principles.md` for engineering standards and [the sandbox guide](docker-sandbox.md) for configuration and lifecycle procedures.

---

## Repository Structure

The following layout includes the approved documentation additions pending repository integration. Directory entries do not imply that a deployment has been implemented.

```text
AzureLandingZone/
│
├── bootstrap/
│
├── management-groups/
│
├── platform/
│   ├── management/
│   ├── connectivity/
│   └── monitoring/
│
├── landing-zones/
│   └── development/
│
├── applications/
│   └── jobassistant/
│       ├── development/
│       └── github-oidc/
│
├── modules/
│   └── key-vault/
├── shared/
├── docs/
│   ├── architecture.md
│   ├── docker-sandbox.md
│   ├── engineering-principles.md
│   ├── project-instructions.md
│   └── reports/
├── scripts/
├── AGENTS.md
└── README.md
```

---

## Repository Design

The repository follows a simple architectural rule:

> **Deployments own infrastructure. Modules define reusable infrastructure.**

### Deployments

Deployments represent complete pieces of infrastructure that can be independently deployed.

Examples:

- bootstrap
- management-groups
- platform/management
- platform/connectivity
- platform/monitoring
- landing-zones/development
- applications/jobassistant/development
- applications/jobassistant/github-oidc

### Applications

Application deployments represent independently managed application workloads and supporting infrastructure.

Each application deployment is managed as its own Terraform root module and maintains its own Terraform state.

Example:

```text
applications/
└── jobassistant/
    ├── development/
    └── github-oidc/
```

Application deployments own application-specific infrastructure such as Resource Groups, App Service Plans, App Services, databases, workload identities, deployment authentication, and other workload resources.

Landing Zone deployments provide the foundational infrastructure required by applications but do not own application resources.

### Modules

Modules are reusable building blocks.

Examples:

- Resource Groups
- Virtual Networks
- Network Security Groups
- Azure Key Vault
- Log Analytics Workspace
- Storage Accounts
- Role Assignments

Modules should never assume where they are being deployed. They simply create infrastructure from supplied variables.

---

## Terraform State Strategy

Terraform state will be stored in the **Management** subscription.

Each deployment maintains an independent state file.

```text
bootstrap.tfstate
management-groups.tfstate
platform-management.tfstate
platform-connectivity.tfstate
platform-monitoring.tfstate
landing-zone-development.tfstate
application-jobassistant-development.tfstate
application-jobassistant-github-oidc.tfstate
```

Benefits of separating state:

- Smaller blast radius
- Independent deployments
- Faster Terraform operations
- Easier collaboration
- Easier troubleshooting

---

## Bootstrap Strategy

The bootstrap deployment is responsible for creating the Terraform backend.

Initially it will use **local state** to create:

- Resource Group
- Storage Account
- Blob Container

Once complete, all remaining deployments will use the remote backend.

---

## Engineering Principles

Detailed engineering standards are maintained in `docs/engineering-principles.md`. Development workflow and authorization boundaries are defined in `AGENTS.md`.

This project follows the following principles:

- Infrastructure as Code first
- Modular design
- Small, independent Terraform states
- Platform services separated from workloads
- Minimal manual Azure configuration
- Reusable modules
- Incremental development
- Documentation before implementation
- Be explicit when it improves safety

### Terraform Naming Convention

Terraform resource names describe the **role** of the resource rather than the Azure resource type or implementation detail.

Good examples:

```hcl
resource "azurerm_resource_group" "backend" {}

resource "azurerm_virtual_network" "hub" {}

resource "azurerm_virtual_network" "development" {}

resource "azurerm_log_analytics_workspace" "monitoring" {}
```

Avoid generic or implementation-based names such as:

```hcl
resource "azurerm_resource_group" "rg1" {}

resource "azurerm_storage_account" "tfstate" {}

resource "azurerm_virtual_network" "vnet1" {}
```

The goal is to make Terraform code read naturally and clearly communicate the purpose of each resource.

---

## Current Design Decisions

### Decision 001

Terraform remote state will be hosted in the **Management** subscription.

---

### Decision 002

Management Groups are deployed independently and are **not** part of the bootstrap deployment.

---

### Decision 003

Each major deployment owns its own Terraform state.

---

### Decision 004

The initial landing zone consists of:

```text
Tenant Root
├── Platform
│   ├── Management
│   └── Connectivity
└── Landing Zones
    └── Development
```

---

### Decision 005

An Identity subscription is intentionally omitted from the initial implementation. Microsoft Entra ID is tenant-wide and a dedicated Identity subscription is unnecessary for the current scope.

---

### Decision 006

Modules define reusable infrastructure.

Deployments consume modules and own the resulting infrastructure.

---

### Decision 007

Terraform resource names should describe the **role** of the resource (for example, `backend`, `hub`, `monitoring`) rather than generic or implementation-specific names.

---

### Decision 008

The bootstrap deployment owns only the Terraform backend infrastructure (Resource Group, Storage Account, and Blob Container). All other Azure resources are deployed by their respective deployments.

---

### Decision 009

Landing Zone deployments discover Platform resources using Azure data sources and environment-specific variables rather than Terraform remote state.

Rationale:

- Preserves the independence of Terraform state files.
- Reduces coupling between deployments.
- Follows the project's configuration management principles by supplying environment-specific values through variables.
- Treats Platform resources as existing Azure infrastructure rather than implementation details of another Terraform deployment.

---

### Decision 010

Application workloads are managed independently from Landing Zone infrastructure.

Application deployments are stored under the `applications/` directory and use separate Terraform root modules and state files for each application deployment.

This separation preserves independent lifecycles between foundational Landing Zone infrastructure and application workloads.

---

### Decision 011

GitHub Actions authentication for JobAssistant uses Microsoft Entra Workload Identity Federation with OpenID Connect (OIDC) rather than long-lived client secrets or App Service publish profiles.

A dedicated Microsoft Entra application and service principal establish the deployment identity. A federated identity credential restricts trust to the intended JobAssistant GitHub repository and deployment environment. The OIDC subject includes the immutable GitHub repository owner ID and repository ID to protect against name reuse. Because the subject also contains the owner and repository names, a rename may require updating the federated identity credential. Verify the exact subject after any rename. Azure RBAC grants only the permissions required for deployment.

The OIDC authentication infrastructure is managed as an independent Terraform deployment under `applications/jobassistant/github-oidc/` and maintains its own Terraform state.

Rationale:

- Eliminates long-lived Azure credentials from GitHub.
- Uses short-lived tokens issued for individual GitHub Actions workflow jobs.
- Limits the trust relationship to the intended repository and deployment environment using immutable GitHub owner and repository identifiers.
- Keeps deployment authentication infrastructure independent from the JobAssistant application hosting infrastructure.
- Establishes the authentication foundation for future JobAssistant CI/CD workflows.

---

### Decision 012

The Connectivity subscription provides centralized hub networking. Workload virtual machines belong in Landing Zone subscriptions.

---

### Decision 013

JobAssistant uses SQLite persistence in its Azure App Service development environment. ALZ-15 configured the application connection string for persistent storage. Application hosting remains owned by `applications/jobassistant/development/`, independently of the GitHub OIDC deployment.

---

### Decision 014

ALZ development execution uses a dedicated Docker Sandbox named `alz`, associated with the AzureLandingZone repository. Azure MCP Server is initially restricted to read-only discovery, with least-privilege Azure RBAC and separate discovery and deployment identities where practical.

Rationale:

- Establishes an isolated, reproducible development environment.
- Separates Azure discovery from authorized infrastructure deployment.
- Preserves existing infrastructure and independent Terraform state boundaries.

Implementation and validation remain pending under ALZ-16.

---

### Decision 015

Centralized credential and secret management uses Azure Key Vault in the Management subscription.

Azure Key Vault remains the preferred centralized secret store. Docker Sandbox dynamic host credential injection is an approved fallback for supported API clients. The two can complement each other. Minimize sandbox exposure by keeping credentials on the host and supplying only non-secret markers to clients. Establish Terraform AzureRM provider and Management backend authentication independently. This decision leaves the approved ALZ-18 deployment plan and execution boundaries unchanged. See the [sandbox procedure](docker-sandbox.md#dynamic-host-credential-injection) for scope and limitations.

Azure Key Vault infrastructure is defined using a reusable Terraform module that receives environment-specific configuration through variables.

Secret values are managed independently of Terraform.

Rationale:

- Centralizes credential and secret management.
- Separates shared platform services from application workloads.
- Supports least-privilege access through Azure RBAC.
- Prevents secret values from being stored in Terraform state.
- Enables reuse of the Azure Key Vault module across subscriptions and deployments.

---

### Decision 016

See the [local Terraform authentication tutorial](tutorials/terraform-keepassxc-authentication.md) for the workstation configuration and owner validation record.

The owner verified local Terraform authentication from Konsole on Fedora KDE Plasma. A Python launcher reads YAML configuration without an interactive menu. Through the existing KDE Secret Service provider, `secret-tool` retrieves the database password from KWallet. Interactive database unlock requires explicit configuration and never runs automatically on failure. Python uses `keepassxc-cli` to read the dedicated Microsoft Entra service principal credentials from the KeePassXC Automation database without displaying values.

| Purpose | Verified scope |
| --- | --- |
| AzureRM resources | Contributor on the Development subscription |
| Remote state | Storage Blob Data Contributor on the Management `tfstate` container |

The launched shell and its children receive the credentials. This session sets `ARM_USE_AZUREAD=true` for the backend and disables other authentication paths with `ARM_USE_CLI=false`, `ARM_USE_MSI=false` and `ARM_USE_OIDC=false`. Entra Blob authorization permits state access without Management subscription Contributor. The container role permits changes across state keys. Independent keys separate deployments but do not isolate their permissions.

**Rationale.** This gives the owner a dedicated local identity independent of an Azure CLI session. KWallet supplies the database password within the owner session. Limiting inheritance reduces credential exposure, although trusted child processes can still read the secret. Centralized secrets remain in the scope of Decision 015. Prefer managed identity or workload identity federation for automation and retain JobAssistant GitHub Actions OIDC.

**Limits.** The owner verified initialization, validation, locking and release, a non-deploying plan and isolation after exit for `platform/management` targeting temporary Development with the existing Management backend. No apply or state migration occurred. This exception grants no ongoing host fallback, permanent Management deployment or sandbox authentication. Decision 014 remains the standard. ALZ-16 readiness is pending.

---

## Future Enhancements

Possible future additions include:

- Testing Landing Zone
- Production Landing Zone
- Azure Firewall
- Azure Bastion
- VPN Gateway
- Azure Policy
- Azure Cost Management budgets
- Defender for Cloud
- JobAssistant GitHub Actions CI/CD deployment workflow (implementation status requires repository verification)
- Azure DevOps pipeline

---

## Terraform Authentication

[Decision 016](#decision-016) covers the owner-operated local workflow. The `alz-17` sandbox is restricted to ALZ-17 documentation. Standard development execution requires the dedicated Docker Sandbox `alz`, as defined in `AGENTS.md` and `docs/engineering-principles.md`. ARM metadata reads through host injection succeeded. In `alz`, broader tooling, network access, Terraform authentication and remote state readiness remain pending verification. Azure MCP Server discovery requires supported read-only configuration and least-privilege Azure RBAC; separate discovery and deployment identities where practical. Host execution is not an automatic fallback.

Automated deployments should use Managed Identity or Workload Identity Federation instead of long-lived credentials.

JobAssistant GitHub Actions authentication uses Microsoft Entra Workload Identity Federation with OpenID Connect (OIDC). GitHub Actions requests a short-lived OIDC token, Microsoft Entra ID validates the configured federated trust, and Azure authorizes the resulting workload identity through Azure RBAC.

Authentication strategy:

```text
Owner-local Terraform         -> Dedicated service principal, Decision 016 limits
Sandbox Development           -> Scoped ARM and Blob REST reads, Terraform pending
Azure MCP Server discovery    -> Read-only access; identity pending approval and verification
Azure-hosted automation       -> Managed Identity
GitHub Actions                -> Workload Identity Federation / OIDC
```

### JobAssistant GitHub Actions OIDC Authentication

```text
GitHub Actions
    │
    │ OIDC token
    ▼
Microsoft Entra ID
    │
    │ Federated identity credential
    ▼
JobAssistant deployment identity
    │
    │ Azure RBAC
    ▼
JobAssistant Azure resources
```

The federated identity credential is restricted to the intended JobAssistant GitHub repository and deployment environment. No Azure client secret or App Service publish profile is required for authentication.

The authentication infrastructure is managed independently under `applications/jobassistant/github-oidc/`. The actual JobAssistant build and deployment workflow is managed separately from this authentication foundation. Its current implementation status requires verification in the application repository.

---

## Additional Engineering Principles

These architectural design principles complement the detailed engineering standards in `docs/engineering-principles.md`.

- Prefer explicit, readable Terraform over clever or highly condensed configurations.
- Optimize for maintainability over minimal code.
- One deployment owns one responsibility.
- Commit one logical change at a time with clear commit messages.

---

## Cost Philosophy

The Azure Landing Zone is designed to minimize development costs while following production engineering practices.

Where appropriate:

- Prefer low-cost Azure SKUs during development.
- Deploy only the resources required for the current module.
- Make high-cost services optional.
- Destroy unused resources when not actively testing, only after reviewing the Terraform plan, assessing consequences, and obtaining explicit project owner authorization.
