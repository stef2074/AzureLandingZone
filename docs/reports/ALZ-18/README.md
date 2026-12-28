# ALZ-18 — Deploy Centralized Azure Key Vault

## Overview

[Jira ALZ-18](https://sjs-org.atlassian.net/browse/ALZ-18) follows Workflow C — Implementation. The owner verified direct Management deployment on 28 December 2026. The owner accepted the implementation. ALZ-18 remains open for documentation approval and task completion. See the [deployment tutorial](../../tutorials/management-key-vault-deployment.md) and [latest verification](key-vault-implementation.md#documentation-corrections-and-verification). The earlier Development checks are historical evidence.

## Engineering Reports

Read the reports in this order. Status reflects the latest project owner confirmations. The two technical reviews include supporting research under Workflow A.

| Order | Report | Purpose | Workflow Stage | Implementation Increment | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | [Repository analysis](repository-analysis.md) | Identify existing deployment patterns, constraints and open decisions. | Stage 2 — Repository Analysis | Before implementation | Approved |
| 2 | [Implementation plan](implementation-plan.md) | Record decisions D01–D19, deployment sequence and validation gates. | Stage 3 — Implementation Planning | All planned increments | Baseline approved, final reconciliation awaiting review |
| 3 | [Terraform foundation review](terraform-foundation-review.md) | Compare the Management root with existing roots and verify corrections C01–C07. | Workflow A review, then Stage 4 — Implementation | Management foundation | Approved |
| 4 | [Credential injection review](credential-injection-review.md) | Trace sandbox credential injection and verify Azure Resource Manager (ARM) reads. | Workflow A inspection supporting Stage 4 — Implementation | 2B | Approved |
| 5 | [Local configuration report](local-configuration-report.md) | Prepare and check Temporary Development configuration and backend settings. | Stage 4 — Implementation | 2A and 2B | Approved |
| 6 | [Documentation review](documentation-review.md) | Check the architecture and sandbox guide against credential and configuration evidence. | Stage 4 — Implementation, documentation review | 2B | Approved |
| 7 | [Report index implementation](report-index-implementation.md) | Record the indexing convention, coverage checks and source checksums. | Stage 4 — Implementation and Stage 5 — Validation | Report index standardization | Approved |
| 8 | [Remote state readiness](remote-state-readiness.md) | Check Management container access and temporary state conflicts. | Stage 4 — Implementation | 2C | Approved |
| 9 | [Key Vault implementation](key-vault-implementation.md) | Preserve earlier reviews and record deployment, security checks, dummy test and limitations. | Stages 4–7 | Initialization through documentation corrections | Implementation accepted, deployment verified, documentation awaiting approval |
| 10 | [Variable standardization](variable-standardization-report.md) | Trace input conventions. | Stage 4 | Foundation | Historical |
| 11 | [Tfvars standardization](tfvars-standardization-report.md) | Trace example conventions. | Stage 4 | Foundation | Historical |
| 12 | [Readiness review](implementation-readiness-review.md) | Record earlier gaps. | Review | Before Increment 4 | Historical |
| 13 | [Terraform consistency](terraform-consistency-review.md) | Record static comparisons. | Review | Through Increment 4 | Supporting evidence |
| 14 | [Deployment strategy review](deployment-strategy-review.md) | Reconcile Management requirements and amendments. | Workflow A and Stage 4 | After Increment 4 | Historical, see current implementation plan |

## Dependencies

ALZ-16 is closed. The credential, local configuration and remote state reports document the earlier validation path. Owner-supplied command history supersedes reconstructed commands. The [final reconciliation](key-vault-implementation.md#final-reconciliation--28-december-2026) supersedes partial deployment status. The ALZ-16 MCP report requires separate disclosure review.

## Index Maintenance

Update this index when reports are added, renamed, superseded or approved for removal. Keep descriptive filenames without numerical prefixes. Check reading order, relative links, stage, increment, status and dependencies. Review the index with the associated reports, obtain project owner approval and commit them together.
