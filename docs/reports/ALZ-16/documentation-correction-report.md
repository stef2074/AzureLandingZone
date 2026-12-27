# ALZ-16 documentation corrections

Workflow C covered one owner-approved documentation increment in the shared workspace on `main`. All five findings passed static review. Owner acceptance remains pending.

| Finding | Updated guidance | Static evidence |
| --- | --- | --- |
| 1. Closure | [AGENTS.md](../../../AGENTS.md), [engineering principles](../../engineering-principles.md) and [project instructions](../../project-instructions.md) distinguish closure and successful recreation from outstanding checks. | [Recreation record](sandbox-recreation-validation.md) confirms workspace retention. Approval requirements still apply. |
| 2. MCP | [Architecture](../../architecture.md#development-environment) places the Reader principal and server on the host. | [Environment file](../../../sbxenv.yaml) loads the host registration at creation. The [earlier inventory](mcp-validation-report.md) covered more than the post-recreation subscription read. |
| 3. Execution | [Platform Management](../../../platform/management/README.md) assigns Terraform to the owner on the host. Negative plans target Development only and cannot be saved or applied. The GET restriction covers dummy secret testing. | Checked against [host policy](../../../README.md) and retained separate approvals. |
| 4. Authentication | [Authentication guidance](../../architecture.md#terraform-authentication) separates CLI prerequisites from Terraform identity and backend checks. | [Tutorial](../../tutorials/terraform-keepassxc-authentication.md) limits the verified plan to temporary Development with the Management backend. |
| 5. Registrations | [Sandbox guide](../../docker-sandbox.md#host-registration-commands) dates both registrations to the ALZ-18 check. | The recreation record reports no sandbox secret registrations. Historical commands remain intact. |

Static checks covered the working-tree diff, local Markdown links and anchors, and `git diff --check` with Git 2.47.3 and Python 3.14.11. The pre-existing tutorial diff matched its original checksum. Agent template text outside the three approved project settings, architecture decisions and historical reports were preserved.

No runtime, credential, Azure or Terraform checks were performed. Cache-free kit building, effective network isolation, stop/resume persistence, read-only enforcement and effective RBAC remain unverified. This review grants no operational authorization.
