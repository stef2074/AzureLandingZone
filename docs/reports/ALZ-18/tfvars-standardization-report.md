# ALZ-18 Terraform variable examples

## Section 1 — Assignment ordering

Workflow C · Sandbox `alz` · Awaiting owner review

Before editing, comparison with each sibling `variables.tf` confirmed five differences. Management, Connectivity and Monitoring put location before the Resource Group. Development landing zone differed in Resource Group, location, Virtual Network and peering order. JobAssistant Development placed the monitoring Resource Group after the application settings.

Static verification passed. Python checked all eight saved examples against declaration order restricted to existing keys. The five edited examples retained all 63 assignment lines byte-for-byte, including spacing, values and placeholders. Blank line positions and final newline status were preserved. No comments were present. Grouping, alignment and newline corrections remain deferred.

Bootstrap, Management Groups and JobAssistant GitHub OIDC remained byte-identical. Bootstrap still omits `resource_group_name` and `container_name`. Terraform was not run.

### Exact working-copy changes

```diff
--- applications/jobassistant/development/terraform.tfvars.example
+++ applications/jobassistant/development/terraform.tfvars.example
@@ -1,14 +1,14 @@
 development_subscription_id = "<DEVELOPMENT_SUBSCRIPTION_ID>"
 management_subscription_id  = "<MANAGEMENT_SUBSCRIPTION_ID>"
 resource_group_name         = "rg-jobassistant-dev"
+monitoring_resource_group_name = "rg-monitoring"
+
 location                    = "eastus2"
-
 app_service_plan_name            = "asp-jobassistant-dev"
 app_service_plan_os_type         = "Linux"
 app_service_plan_sku_name        = "F1"
 app_service_name                 = "app-jobassistant-dev"
 app_service_dotnet_version       = "10.0"
+
 app_service_sqlite_database_path = "/home/data/jobassistant.db"
-
-monitoring_resource_group_name = "rg-monitoring"
 log_analytics_workspace_name   = "law-monitoring"
\ No newline at end of file
--- landing-zones/development/terraform.tfvars.example
+++ landing-zones/development/terraform.tfvars.example
@@ -1,19 +1,19 @@
 development_subscription_id  = "<DEVELOPMENT_SUBSCRIPTION_ID>"
 connectivity_subscription_id = "<CONNECTIVITY_SUBSCRIPTION_ID>"
+resource_group_name          = "rg-development"
+connectivity_resource_group_name = "rg-connectivity"
+
 location                     = "eastus2"
-resource_group_name          = "rg-development"
+virtual_network_name          = "vnet-development"
 
-connectivity_resource_group_name = "rg-connectivity"
 hub_virtual_network_name         = "vnet-hub"
-
-hub_to_development_peering_name = "peer-hub-to-development"
-development_to_hub_peering_name = "peer-development-to-hub"
-
-virtual_network_name          = "vnet-development"
 virtual_network_address_space = "10.110.0.0/16"
 
 development_subnet_name           = "DevelopmentSubnet"
 development_subnet_address_prefix = "10.110.0.0/24"
 
 network_security_group_name = "nsg-development"
-route_table_name            = "rt-development"
\ No newline at end of file
+route_table_name            = "rt-development"
+
+hub_to_development_peering_name = "peer-hub-to-development"
+development_to_hub_peering_name = "peer-development-to-hub"
\ No newline at end of file
--- platform/connectivity/terraform.tfvars.example
+++ platform/connectivity/terraform.tfvars.example
@@ -1,6 +1,6 @@
 connectivity_subscription_id = "<CONNECTIVITY_SUBSCRIPTION_ID>"
+resource_group_name          = "rg-connectivity"
 location                     = "eastus2"
-resource_group_name          = "rg-connectivity"
 
 virtual_network_name          = "vnet-hub"
 virtual_network_address_space = "10.100.0.0/16"
--- platform/management/terraform.tfvars.example
+++ platform/management/terraform.tfvars.example
@@ -1,6 +1,6 @@
 target_subscription_id = "<DEVELOPMENT_SUBSCRIPTION_ID>"
+resource_group_name    = "rg-security-test"
 location               = "eastus2"
-resource_group_name    = "rg-security-test"
 
 key_vault_name                    = "kv-alz-test"
 key_vault_service_tier            = "standard"
--- platform/monitoring/terraform.tfvars.example
+++ platform/monitoring/terraform.tfvars.example
@@ -2,8 +2,8 @@
 connectivity_subscription_id = "<CONNECTIVITY_SUBSCRIPTION_ID>"
 development_subscription_id  = "<DEVELOPMENT_SUBSCRIPTION_ID>"
 
+resource_group_name = "rg-monitoring"
 location            = "eastus2"
-resource_group_name = "rg-monitoring"
 
 log_analytics_workspace_name              = "law-monitoring"
 log_analytics_workspace_sku               = "PerGB2018"
```

## Section 2 — Logical grouping

Section 1 approved. Section 2 awaits owner review.

Separated Subscription IDs from Resource Group names and location. Grouped related settings by resource, keeping the Virtual Network fields together in approved order, with separate Network Security Group and Route Table groups. Kept the paired peerings and the three Activity Log Diagnostic Settings together by resource type. Management separates vault identity and tier, RBAC and deletion protections, network rules, and owner access. GitHub OIDC separates the tenant, Subscription, application, federation inputs and target Resource Group.

Static verification passed across eight examples. Python compared each saved file with its Section 1 working copy. Six changed. Management Groups and Monitoring already matched and remained byte-identical. Each group boundary has one blank line. All nonblank lines matched byte-for-byte in order, preserving alignment, values, placeholders and omissions. Final newline status was unchanged in every file. Terraform was not run.

### Exact Section 2 changes

```diff
--- applications/jobassistant/development/terraform.tfvars.example
+++ applications/jobassistant/development/terraform.tfvars.example
@@ -2,6 +2,7 @@
 management_subscription_id  = "<MANAGEMENT_SUBSCRIPTION_ID>"
+
 resource_group_name         = "rg-jobassistant-dev"
 monitoring_resource_group_name = "rg-monitoring"
+location                    = "eastus2"
 
-location                    = "eastus2"
 app_service_plan_name            = "asp-jobassistant-dev"
@@ -9,6 +10,7 @@
 app_service_plan_sku_name        = "F1"
+
 app_service_name                 = "app-jobassistant-dev"
 app_service_dotnet_version       = "10.0"
+app_service_sqlite_database_path = "/home/data/jobassistant.db"
 
-app_service_sqlite_database_path = "/home/data/jobassistant.db"
 log_analytics_workspace_name   = "law-monitoring"
\ No newline at end of file
--- applications/jobassistant/github-oidc/terraform.tfvars.example
+++ applications/jobassistant/github-oidc/terraform.tfvars.example
@@ -1,2 +1,3 @@
 tenant_id                   = "<MICROSOFT_ENTRA_TENANT_ID>"
+
 development_subscription_id = "<DEVELOPMENT_SUBSCRIPTION_ID>"
@@ -4,2 +5,3 @@
 github_actions_application_name = "app-jobassistant-github-actions"
+
 github_repository_owner         = "stef2074"
--- bootstrap/terraform.tfvars.example
+++ bootstrap/terraform.tfvars.example
@@ -1,3 +1,5 @@
 management_subscription_id = "<MANAGEMENT_SUBSCRIPTION_ID>"
+
 location                   = "eastus2"
+
 storage_account_name       = "<STORAGE_ACCOUNT_NAME>"
--- landing-zones/development/terraform.tfvars.example
+++ landing-zones/development/terraform.tfvars.example
@@ -2,8 +2,8 @@
 connectivity_subscription_id = "<CONNECTIVITY_SUBSCRIPTION_ID>"
+
 resource_group_name          = "rg-development"
 connectivity_resource_group_name = "rg-connectivity"
+location                     = "eastus2"
 
-location                     = "eastus2"
 virtual_network_name          = "vnet-development"
-
 hub_virtual_network_name         = "vnet-hub"
@@ -15,2 +15,3 @@
 network_security_group_name = "nsg-development"
+
 route_table_name            = "rt-development"
--- platform/connectivity/terraform.tfvars.example
+++ platform/connectivity/terraform.tfvars.example
@@ -1,2 +1,3 @@
 connectivity_subscription_id = "<CONNECTIVITY_SUBSCRIPTION_ID>"
+
 resource_group_name          = "rg-connectivity"
@@ -14,2 +15,3 @@
 network_security_group_name = "nsg-shared-services"
+
 route_table_name            = "rt-shared-services"
--- platform/management/terraform.tfvars.example
+++ platform/management/terraform.tfvars.example
@@ -1,2 +1,3 @@
 target_subscription_id = "<DEVELOPMENT_SUBSCRIPTION_ID>"
+
 resource_group_name    = "rg-security-test"
@@ -6,2 +7,3 @@
 key_vault_service_tier            = "standard"
+
 role_based_access_control_enabled = true
```

## Section 3 — Assignment alignment

Sections 1 and 2 approved. Section 3 awaits owner review.

Adjusted spaces before the assignment operator on 26 lines in 7 of eight examples. Each group uses the longest variable name plus one space to set the operator column.

Static verification passed. Python checked 79 assignments across 39 logical groups in the eight saved files. Each group has one operator column and exactly one space after its longest name. Normalizing only spaces between each name and its first equals sign produced byte-identical content relative to Section 2. This preserves ordering, group boundaries, names, values, placeholders and omissions. Final newline status matched for every file. Terraform was not run.

### Exact Section 3 changes

```diff
--- applications/jobassistant/development/terraform.tfvars.example
+++ applications/jobassistant/development/terraform.tfvars.example
@@ -3,9 +3,9 @@
 
-resource_group_name         = "rg-jobassistant-dev"
+resource_group_name            = "rg-jobassistant-dev"
 monitoring_resource_group_name = "rg-monitoring"
-location                    = "eastus2"
+location                       = "eastus2"
 
-app_service_plan_name            = "asp-jobassistant-dev"
-app_service_plan_os_type         = "Linux"
-app_service_plan_sku_name        = "F1"
+app_service_plan_name     = "asp-jobassistant-dev"
+app_service_plan_os_type  = "Linux"
+app_service_plan_sku_name = "F1"
 
@@ -15,2 +15,2 @@
 
-log_analytics_workspace_name   = "law-monitoring"
\ No newline at end of file
+log_analytics_workspace_name = "law-monitoring"
\ No newline at end of file
--- applications/jobassistant/github-oidc/terraform.tfvars.example
+++ applications/jobassistant/github-oidc/terraform.tfvars.example
@@ -1,2 +1,2 @@
-tenant_id                   = "<MICROSOFT_ENTRA_TENANT_ID>"
+tenant_id = "<MICROSOFT_ENTRA_TENANT_ID>"
 
@@ -6,7 +6,7 @@
 
-github_repository_owner         = "stef2074"
-github_repository_owner_id      = "51519112"
-github_repository_name          = "JobAssistant"
-github_repository_id            = "1303297643"
-github_environment_name         = "development"
+github_repository_owner    = "stef2074"
+github_repository_owner_id = "51519112"
+github_repository_name     = "JobAssistant"
+github_repository_id       = "1303297643"
+github_environment_name    = "development"
 
--- bootstrap/terraform.tfvars.example
+++ bootstrap/terraform.tfvars.example
@@ -2,4 +2,4 @@
 
-location                   = "eastus2"
+location = "eastus2"
 
-storage_account_name       = "<STORAGE_ACCOUNT_NAME>"
+storage_account_name = "<STORAGE_ACCOUNT_NAME>"
--- landing-zones/development/terraform.tfvars.example
+++ landing-zones/development/terraform.tfvars.example
@@ -3,8 +3,8 @@
 
-resource_group_name          = "rg-development"
+resource_group_name              = "rg-development"
 connectivity_resource_group_name = "rg-connectivity"
-location                     = "eastus2"
+location                         = "eastus2"
 
 virtual_network_name          = "vnet-development"
-hub_virtual_network_name         = "vnet-hub"
+hub_virtual_network_name      = "vnet-hub"
 virtual_network_address_space = "10.110.0.0/16"
@@ -16,3 +16,3 @@
 
-route_table_name            = "rt-development"
+route_table_name = "rt-development"
 
--- management-groups/terraform.tfvars.example
+++ management-groups/terraform.tfvars.example
@@ -1,2 +1,2 @@
-tenant_root_group_id         = "<TENANT_ROOT_MANAGEMENT_GROUP_ID>"
+tenant_root_group_id = "<TENANT_ROOT_MANAGEMENT_GROUP_ID>"
 
--- platform/connectivity/terraform.tfvars.example
+++ platform/connectivity/terraform.tfvars.example
@@ -2,4 +2,4 @@
 
-resource_group_name          = "rg-connectivity"
-location                     = "eastus2"
+resource_group_name = "rg-connectivity"
+location            = "eastus2"
 
@@ -16,2 +16,2 @@
 
-route_table_name            = "rt-shared-services"
+route_table_name = "rt-shared-services"
--- platform/management/terraform.tfvars.example
+++ platform/management/terraform.tfvars.example
@@ -2,7 +2,7 @@
 
-resource_group_name    = "rg-security-test"
-location               = "eastus2"
+resource_group_name = "rg-security-test"
+location            = "eastus2"
 
-key_vault_name                    = "kv-alz-test"
-key_vault_service_tier            = "standard"
+key_vault_name         = "kv-alz-test"
+key_vault_service_tier = "standard"
 
```

## Section 4 — End-of-file newline consistency

Sections 1–3 approved. Section 4 awaits owner review.

Added one LF byte (0x0A) to each of 4 examples missing a final newline. The other 4 examples already ended with one LF and remained byte-identical.

Static verification passed. Python reread all eight files and confirmed exactly one final LF with no trailing blank lines. Every byte before that LF matched the Section 3 working copy excluding its optional final LF. This preserves ordering, grouping, alignment, names, values, placeholders and omissions. Terraform was not run.

### Exact Section 4 changes

```diff
--- applications/jobassistant/development/terraform.tfvars.example
+++ applications/jobassistant/development/terraform.tfvars.example
@@ -15,2 +15,2 @@
 
-log_analytics_workspace_name = "law-monitoring"
\ No newline at end of file
+log_analytics_workspace_name = "law-monitoring"
--- applications/jobassistant/github-oidc/terraform.tfvars.example
+++ applications/jobassistant/github-oidc/terraform.tfvars.example
@@ -12,2 +12,2 @@
 
-jobassistant_resource_group_name = "rg-jobassistant-dev"
\ No newline at end of file
+jobassistant_resource_group_name = "rg-jobassistant-dev"
--- landing-zones/development/terraform.tfvars.example
+++ landing-zones/development/terraform.tfvars.example
@@ -19,2 +19,2 @@
 hub_to_development_peering_name = "peer-hub-to-development"
-development_to_hub_peering_name = "peer-development-to-hub"
\ No newline at end of file
+development_to_hub_peering_name = "peer-development-to-hub"
--- platform/monitoring/terraform.tfvars.example
+++ platform/monitoring/terraform.tfvars.example
@@ -13,2 +13,2 @@
 connectivity_activity_log_diagnostic_setting_name = "ds-connectivity-activity-log"
-development_activity_log_diagnostic_setting_name  = "ds-development-activity-log"
\ No newline at end of file
+development_activity_log_diagnostic_setting_name  = "ds-development-activity-log"
```
