# ALZ-17 — Deploy Centralized Azure Key Vault

## Overview

[Jira ALZ-17](https://sjs-org.atlassian.net/browse/ALZ-17) follows Workflow C — Implementation. The work covers temporary verification in Development and permanent deployment in Management.

## Engineering Reports

Read the reports in this order. Status reflects the latest project owner confirmations. The two technical reviews include supporting research under Workflow A.

| Order | Report | Purpose | Workflow Stage | Implementation Increment | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | [Repository analysis](repository-analysis.md) | Identify existing deployment patterns, constraints and open decisions. | Stage 2 — Repository Analysis | Before implementation | Approved |
| 2 | [Implementation plan](implementation-plan.md) | Record decisions D01–D19, deployment sequence and validation gates. | Stage 3 — Implementation Planning | All planned increments | Approved |
| 3 | [Terraform foundation review](terraform-foundation-review.md) | Compare the Management root with existing roots and verify corrections C01–C07. | Workflow A review, then Stage 4 — Implementation | Management foundation | Approved |
| 4 | [Credential injection review](credential-injection-review.md) | Trace sandbox credential injection and verify Azure Resource Manager (ARM) reads. | Workflow A inspection supporting Stage 4 — Implementation | 2B | Approved |
| 5 | [Local configuration report](local-configuration-report.md) | Prepare and check Temporary Development configuration and backend settings. | Stage 4 — Implementation | 2A and 2B | Approved |
| 6 | [Documentation review](documentation-review.md) | Check the architecture and sandbox guide against credential and configuration evidence. | Stage 4 — Implementation, documentation review | 2B | Approved |
| 7 | [Report index implementation](report-index-implementation.md) | Record the indexing convention, coverage checks and source checksums. | Stage 4 — Implementation and Stage 5 — Validation | Report index standardization | Pending project owner approval |

## Dependencies

The approved plan resolves the analysis questions and guides the foundation work. The credential review supports local configuration, and both inform the consolidated documentation review. The index covers all six earlier reports and its own implementation report.

[ALZ-16](https://sjs-org.atlassian.net/browse/ALZ-16) remains open for Terraform provider authentication, backend authentication, and verification of remote state access and ownership. ARM reads and Storage registration alone cannot establish readiness for Terraform operations.

No entire report is superseded. In the credential review, owner-supplied command history supersedes the reconstructed commands. Use the local configuration report’s consolidated checkpoint for current results.

## Index Maintenance

Update this index when reports are added, renamed, superseded or approved for removal. Keep descriptive filenames without numerical prefixes. Check reading order, relative links, stage, increment, status and dependencies. Review the index with the associated reports, obtain project owner approval and commit them together.
