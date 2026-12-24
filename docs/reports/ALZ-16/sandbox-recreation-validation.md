# ALZ-16 post-closure sandbox recreation validation

This report consolidates the owner's recreation results and Codex's MCP discovery output. It supplements the [implementation review](implementation-review.md) and [earlier inventory](mcp-validation-report.md). No tests were repeated for this report.

## Host prerequisite and automatic loading

Register `alz-azure` on the host before creating `alz`. The [environment definition](../../../sbxenv.yaml) uses a `postCreate` hook to load that existing registration automatically. The hook runs `sbx mcp load alz-azure --sandbox "$SBX_SANDBOX_NAME"` with a three-minute timeout. Credentials remain on the host.

## Recorded results

| Check | Observation |
| --- | --- |
| Recreation | Sandbox recreation succeeded and the shared repository workspace was retained. |
| Tools | Codex CLI 0.180.0, Git 2.47.3 and Azure CLI 2.94.1 were operational. |
| Sandbox `PATH` | Neither `terraform` nor `azmcp` was present. |
| Secrets | The recreated sandbox had no temporary secrets mount or sandbox secret registrations. |
| MCP connection | The owner confirmed automatic loading of `alz-azure` through `sbx inspect alz`. |
| Subscription discovery | Codex called `subscription_list` through MCP and received HTTP 200 with three enabled subscriptions — Management, Connectivity and Development. |

## Evidence limits

Cache-free kit building, effective network isolation and stop/resume persistence remain unverified. The workspace observation covers recreation only. Subscription discovery establishes read access for that query alone.
