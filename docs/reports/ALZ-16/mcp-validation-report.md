# ALZ-16 MCP validation report

Azure inventory on 2026-12-24 via `alz-azure` using `subscription_list`, `group_list` and `group_resource_list`. Counts reflect resources visible to MCP.

## Management

`efbe552f-69d6-4c72-b4ea-8ce609f3eba6` · Enabled

### rg-tfstate (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| stlandingzonetfstate001 | Microsoft.Storage/storageAccounts | eastus2 |

### rg-monitoring (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| law-monitoring | Microsoft.OperationalInsights/workspaces | eastus2 |

## Connectivity

`bb9900e8-6060-4cb0-aee3-02e99eec6f7d` · Enabled

### rg-connectivity (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| vnet-hub | Microsoft.Network/virtualNetworks | eastus2 |
| nsg-shared-services | Microsoft.Network/networkSecurityGroups | eastus2 |
| rt-shared-services | Microsoft.Network/routeTables | eastus2 |

### NetworkWatcherRG (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| NetworkWatcher_eastus2 | Microsoft.Network/networkWatchers | eastus2 |

## Development

`7823d77f-87a7-4704-9eec-21751a4d42bb` · Enabled

### rg-development (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| vnet-development | Microsoft.Network/virtualNetworks | eastus2 |
| nsg-development | Microsoft.Network/networkSecurityGroups | eastus2 |
| rt-development | Microsoft.Network/routeTables | eastus2 |

### NetworkWatcherRG (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| NetworkWatcher_eastus2 | Microsoft.Network/networkWatchers | eastus2 |

### rg-jobassistant-dev (eastus2)

| Resource | Type | Location |
| --- | --- | --- |
| asp-jobassistant-dev | Microsoft.Web/serverFarms | eastus2 |
| app-jobassistant-dev | Microsoft.Web/sites | eastus2 |

## Validation summary

3 enabled subscriptions, 7 resource groups and 12 resources. All group queries succeeded. Direct server lookup and the tool names `list_subscriptions` and `resource_list` were unavailable. The registered MCP gateway exposed the discovery tools listed above.
