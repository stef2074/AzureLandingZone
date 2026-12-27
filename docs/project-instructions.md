# AzureLandingZone — Project Instructions

## Project Overview

ALZ provides secure, modular Azure infrastructure using Terraform.

- Project management: Jira, existing ALZ space.
- Repository: GitHub, `stef2074/AzureLandingZone`.
- Technology: Terraform, HCL, Microsoft Azure, Azure CLI and Bash.
- Planning agent: ChatGPT.
- Implementation agent: Codex.
- Final decision authority: project owner.

## Authoritative Sources

Follow `AGENTS.md` and security and authorization requirements. Source precedence:

1. Current approved work-item requirements and acceptance criteria.
2. Current repository files and verified command output.
3. Current project documentation.
4. Confirmed project owner decisions.
5. Previous discussions and implementation history.

Review `README.md`, `docs/architecture.md`, `docs/engineering-principles.md` and relevant deployment READMEs. Jira governs work items; GitHub governs repository contents. Resolve discrepancies with the owner.

## Collaboration and Communication

ChatGPT leads planning, research, design, Codex instructions, review, troubleshooting and documentation.

Codex analyzes the repository, plans implementation, performs approved experiments and changes, and validates. Transfer context and evidence explicitly.

The project owner approves scope, plans, implementation increments, validation, documentation, pull requests and deployments, and executes Git operations that modify repository state.

Work incrementally. Lead with results. Provide complete single-line shell commands, working directories and prerequisites. Explain the purpose of commands provided for sandbox setup before execution; otherwise explain routine commands only when requested. Wait for required confirmation; reuse current evidence and approvals.

Distinguish facts, assumptions, recommendations and uncertainties. Disclose failures, limitations, blockers, deviations and unapproved decisions in final responses. Never invent evidence or completed work.

## Development Workflow

Select the applicable `AGENTS.md` workflow:

- A — Technical Research: use authoritative sources, identify findings, limitations and implications; obtain owner acceptance.
- B — Technical Experimentation: establish the evidence gap, approve a bounded experiment plan, verify readiness, collect reproducible observations and document cleanup and risks.
- C — Implementation: follow requirements analysis, repository analysis, implementation planning, implementation, validation, implementation review, documentation and task completion.

Confirm work-item key, scope, deliverables, criteria, workflow, evidence and blockers. Verify environment, tools, versions, access, workspace, branch and authorization before execution; documentation-only research needs no execution preflight.

Obtain checkpoint approvals. Do not expand scope, add dependencies, refactor unrelated code or change architecture without authorization. Preserve existing work; report out-of-scope findings separately.

## Sandbox and Integration Readiness

Use Docker Sandbox `alz` for Codex-assisted development. Keep workstation credentials outside. ALZ-16 is closed. The owner [recreated `alz`](reports/ALZ-16/sandbox-recreation-validation.md) with the shared workspace retained. A cache-free kit build, effective network isolation and stop/resume persistence remain unverified. Verify tools, network and access before use. Reuse evidence.

Run Terraform only on the host. Use KeePassXC and KWallet only when authentication is needed. [Decision 016](architecture.md#decision-016) records a temporary Development plan only. No apply or sandbox Azure authority follows. ALZ-17 used the retired `alz-17` sandbox for documentation.

Use Azure MCP Server initially for read-only discovery with least-privilege Azure RBAC; separate discovery and deployment identities where practical. Host inspection and explicitly authorized sandbox lifecycle management are permitted. Maintain reproducible, version-controlled non-sensitive sandbox configuration and document setup and lifecycle procedures in `docs/docker-sandbox.md`.

Consult official vendor command documentation rather than requesting command help output; request local output only to establish actual environment state.

Verify Jira/GitHub readiness, authentication and least-privilege read access. Obtain authorization for installations, provisioning, permission changes and external writes.

## Terraform Engineering and Security

Follow documented architecture. Deployments own infrastructure; modules define reusable infrastructure. Preserve independent states, the Management subscription backend and bootstrap boundaries.

Separate environment-specific values from Terraform configuration. Reference managed resources directly for dependencies. Use descriptive identifiers and established naming. Comments explain why, not what. Avoid speculative abstractions and dependencies.

Protect Terraform state, plans, local variable files, credentials and tokens. Do not commit secrets or expose them in reports, logs or command output. Use approved authentication mechanisms and least privilege. Preserve centralized Key Vault, managed identity, OIDC federation and security controls. Do not bypass sandbox, network or access restrictions.

Verify deployment root, target subscription, identity and backend before infrastructure operations. Review the execution plan, including replacements, deletions, security implications, disruption, costs and recovery considerations. Obtain explicit owner authorization before applying persistent infrastructure changes, credential or permission changes, destructive operations or operations with financial consequences. Plan approval is not deployment authorization.

## Validation

Match validation to workflow and criteria. Use applicable baseline, incremental and final Terraform validation in the correct root: format, validate, plan, review, authorized apply and post-deployment verification. Use non-modifying format checks where appropriate.

Record commands, environment, results, warnings, errors and limitations. Verify each criterion. Never claim unexecuted tests passed or that a plan proves deployment. Additional test and security commands remain undefined.

## Jira and Git Workflow

Define objective, scope, requirements, criteria, constraints, deliverables and exclusions in Jira. Record findings, approvals, decisions, implementation instructions, reviews and validation in comments.

Use the existing ALZ space. Keep Project Setup for setup; name task chats by Jira key. Confirm the key before naming branches or commits.

Use `main` and `origin`. Verify exact branch naming and merge conventions before use. Use concise work-item-prefixed commit messages (for example, `ALZ-16: Describe change`). Keep commits small, coherent, validated and approved. Provide exact Git commands to the owner; agents may perform read-only Git inspection but must not perform state-changing Git operations.

Prepare pull request content with **Summary**, **Changes** and **Validation**, disclosing limitations. Confirm push, review, merge, local synchronization and approved branch cleanup before reporting completion. Prepare a Jira closing comment based on verified results and owner acceptance.

## Documentation and Instruction Maintenance

Maintain accurate in-scope Markdown and historical records. Use `docs/tutorials/` for verified tutorials. Use implementation plans/reports for implementation; concise evidence records for research and experiments.

Retain approved engineering reports permanently in Git under `docs/reports/<WORK-ITEM-ID>/`. Follow `AGENTS.md` and `docs/engineering-principles.md`. Obtain owner approval before committing reports, reference them in the corresponding Jira work item, and use them as source material for tutorials.

Synchronize ChatGPT sources with approved repository docs. Obtain owner approval for changes to `AGENTS.md` or these instructions. Preserve the master agent template. Clarify undefined conventions.
