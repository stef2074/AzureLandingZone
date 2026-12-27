# ALZ-18 variable description capitalization

Workflow C · Single owner-specified increment · Awaiting owner review

Changed 43 descriptions across nine files in sandbox `alz`. The requested Subscription capitalization supersedes lowercase examples in the engineering principles for this increment. Existing Key Vault, RBAC and plural IDs wording was preserved. No URI occurrence required editing.

Python 3.14.11 static comparison verified case-only edits on description lines and byte-for-byte preservation elsewhere, including line endings. No Terraform execution or Git state operations. The diff uses the immediate working copies as its baseline, including the untracked child module. Each minus line is the original and each plus line its replacement.

## `applications/jobassistant/development/variables.tf`

```diff
--- applications/jobassistant/development/variables.tf
+++ applications/jobassistant/development/variables.tf
@@ -1,3 +1,3 @@
 variable "development_subscription_id" {
-  description = "Azure subscription ID used for the Development subscription."
+  description = "Azure Subscription ID used for the Development Subscription."
   type        = string
@@ -6,3 +6,3 @@
 variable "management_subscription_id" {
-  description = "Azure subscription ID used for the Management subscription."
+  description = "Azure Subscription ID used for the Management Subscription."
   type        = string
```

## `applications/jobassistant/github-oidc/variables.tf`

```diff
--- applications/jobassistant/github-oidc/variables.tf
+++ applications/jobassistant/github-oidc/variables.tf
@@ -6,3 +6,3 @@
 variable "development_subscription_id" {
-  description = "Azure subscription ID used for the Development subscription."
+  description = "Azure Subscription ID used for the Development Subscription."
   type        = string
```

## `bootstrap/variables.tf`

```diff
--- bootstrap/variables.tf
+++ bootstrap/variables.tf
@@ -1,3 +1,3 @@
 variable "management_subscription_id" {
-  description = "Azure subscription ID used for the Management subscription."
+  description = "Azure Subscription ID used for the Management Subscription."
   type        = string
```

## `landing-zones/development/variables.tf`

```diff
--- landing-zones/development/variables.tf
+++ landing-zones/development/variables.tf
@@ -1,3 +1,3 @@
 variable "development_subscription_id" {
-  description = "Azure subscription ID used for the Development subscription."
+  description = "Azure Subscription ID used for the Development Subscription."
   type        = string
@@ -6,3 +6,3 @@
 variable "connectivity_subscription_id" {
-  description = "Azure subscription ID used for the Connectivity subscription."
+  description = "Azure Subscription ID used for the Connectivity Subscription."
   type        = string
@@ -11,3 +11,3 @@
 variable "resource_group_name" {
-  description = "Name of the resource group used for Development Landing Zone resources."
+  description = "Name of the Resource Group used for Development Landing Zone resources."
   type        = string
@@ -16,3 +16,3 @@
 variable "connectivity_resource_group_name" {
-  description = "Name of the resource group used for Platform Connectivity resources."
+  description = "Name of the Resource Group used for Platform Connectivity resources."
   type        = string
@@ -26,3 +26,3 @@
 variable "virtual_network_name" {
-  description = "Name of the Development Landing Zone virtual network."
+  description = "Name of the Development Landing Zone Virtual Network."
   type        = string
@@ -31,3 +31,3 @@
 variable "hub_virtual_network_name" {
-  description = "Name of the Platform Connectivity virtual network."
+  description = "Name of the Platform Connectivity Virtual Network."
   type        = string
@@ -36,3 +36,3 @@
 variable "virtual_network_address_space" {
-  description = "Address space for the Development Landing Zone virtual network."
+  description = "Address space for the Development Landing Zone Virtual Network."
   type        = string
@@ -41,3 +41,3 @@
 variable "development_subnet_name" {
-  description = "Name of the Development subnet."
+  description = "Name of the Development Subnet."
   type        = string
@@ -46,3 +46,3 @@
 variable "development_subnet_address_prefix" {
-  description = "Address prefix for the Development subnet."
+  description = "Address prefix for the Development Subnet."
   type        = string
@@ -51,3 +51,3 @@
 variable "network_security_group_name" {
-  description = "Name of the network security group used for Development Landing Zone resources."
+  description = "Name of the Network Security Group used for Development Landing Zone resources."
   type        = string
@@ -56,3 +56,3 @@
 variable "route_table_name" {
-  description = "Name of the route table used for Development Landing Zone resources."
+  description = "Name of the Route Table used for Development Landing Zone resources."
   type        = string
@@ -61,3 +61,3 @@
 variable "hub_to_development_peering_name" {
-  description = "Name of the virtual network peering from the Platform Connectivity hub to the Development Landing Zone."
+  description = "Name of the Virtual Network Peering from the Platform Connectivity hub to the Development Landing Zone."
   type        = string
@@ -66,3 +66,3 @@
 variable "development_to_hub_peering_name" {
-  description = "Name of the virtual network peering from the Development Landing Zone to the Platform Connectivity hub."
+  description = "Name of the Virtual Network Peering from the Development Landing Zone to the Platform Connectivity hub."
   type        = string
```

## `management-groups/variables.tf`

```diff
--- management-groups/variables.tf
+++ management-groups/variables.tf
@@ -6,3 +6,3 @@
 variable "management_subscription_id" {
-  description = "Azure subscription ID assigned to the Management Management Group."
+  description = "Azure Subscription ID assigned to the Management Management Group."
   type        = string
@@ -11,3 +11,3 @@
 variable "connectivity_subscription_id" {
-  description = "Azure subscription ID assigned to the Connectivity Management Group."
+  description = "Azure Subscription ID assigned to the Connectivity Management Group."
   type        = string
@@ -16,3 +16,3 @@
 variable "development_subscription_id" {
-  description = "Azure subscription ID assigned to the Development Management Group."
+  description = "Azure Subscription ID assigned to the Development Management Group."
   type        = string
```

## `modules/key-vault/variables.tf`

```diff
--- modules/key-vault/variables.tf
+++ modules/key-vault/variables.tf
@@ -1,3 +1,3 @@
 variable "resource_group_name" {
-  description = "Name of the resource group containing the Key Vault."
+  description = "Name of the Resource Group containing the Key Vault."
   type        = string
```

## `platform/connectivity/variables.tf`

```diff
--- platform/connectivity/variables.tf
+++ platform/connectivity/variables.tf
@@ -3,3 +3,3 @@
 variable "connectivity_subscription_id" {
-  description = "Azure subscription ID used for the Connectivity subscription."
+  description = "Azure Subscription ID used for the Connectivity Subscription."
   type        = string
@@ -8,3 +8,3 @@
 variable "resource_group_name" {
-  description = "Name of the resource group used for Platform Connectivity resources."
+  description = "Name of the Resource Group used for Platform Connectivity resources."
   type        = string
@@ -18,3 +18,3 @@
 variable "virtual_network_name" {
-  description = "Name of the Platform Connectivity virtual network."
+  description = "Name of the Platform Connectivity Virtual Network."
   type        = string
@@ -23,3 +23,3 @@
 variable "virtual_network_address_space" {
-  description = "Address space for the Platform Connectivity virtual network."
+  description = "Address space for the Platform Connectivity Virtual Network."
   type        = string
@@ -28,3 +28,3 @@
 variable "gateway_subnet_name" {
-  description = "Name of the Gateway subnet."
+  description = "Name of the Gateway Subnet."
   type        = string
@@ -33,3 +33,3 @@
 variable "gateway_subnet_address_prefix" {
-  description = "Address prefix for the Gateway subnet."
+  description = "Address prefix for the Gateway Subnet."
   type        = string
@@ -38,3 +38,3 @@
 variable "shared_services_subnet_name" {
-  description = "Name of the Shared Services subnet."
+  description = "Name of the Shared Services Subnet."
   type        = string
@@ -43,3 +43,3 @@
 variable "shared_services_subnet_address_prefix" {
-  description = "Address prefix for the Shared Services subnet."
+  description = "Address prefix for the Shared Services Subnet."
   type        = string
@@ -48,3 +48,3 @@
 variable "network_security_group_name" {
-  description = "Name of the network security group used for Platform Connectivity resources."
+  description = "Name of the Network Security Group used for Platform Connectivity resources."
   type        = string
@@ -53,3 +53,3 @@
 variable "route_table_name" {
-  description = "Name of the route table used for Platform Connectivity resources."
+  description = "Name of the Route Table used for Platform Connectivity resources."
   type        = string
```

## `platform/management/variables.tf`

```diff
--- platform/management/variables.tf
+++ platform/management/variables.tf
@@ -3,3 +3,3 @@
 variable "target_subscription_id" {
-  description = "Azure subscription ID used for the Development or Management subscription."
+  description = "Azure Subscription ID used for the Development or Management Subscription."
   type        = string
@@ -8,3 +8,3 @@
 variable "resource_group_name" {
-  description = "Name of the resource group used for Platform Management resources."
+  description = "Name of the Resource Group used for Platform Management resources."
   type        = string
```

## `platform/monitoring/variables.tf`

```diff
--- platform/monitoring/variables.tf
+++ platform/monitoring/variables.tf
@@ -1,3 +1,3 @@
 variable "management_subscription_id" {
-  description = "Azure subscription id used for the Management subscription."
+  description = "Azure Subscription ID used for the Management Subscription."
   type        = string
@@ -6,3 +6,3 @@
 variable "connectivity_subscription_id" {
-  description = "Azure subscription id used for the Connectivity subscription."
+  description = "Azure Subscription ID used for the Connectivity Subscription."
   type        = string
@@ -11,3 +11,3 @@
 variable "development_subscription_id" {
-  description = "Azure subscription id used for the Development subscription."
+  description = "Azure Subscription ID used for the Development Subscription."
   type        = string
@@ -16,3 +16,3 @@
 variable "resource_group_name" {
-  description = "Name of the resource group used for monitoring resources."
+  description = "Name of the Resource Group used for monitoring resources."
   type        = string
@@ -26,3 +26,3 @@
 variable "log_analytics_workspace_name" {
-  description = "Name of the log analytics workspace."
+  description = "Name of the Log Analytics Workspace."
   type        = string
@@ -31,3 +31,3 @@
 variable "log_analytics_workspace_sku" {
-  description = "Pricing sku of the log analytics workspace."
+  description = "Pricing SKU of the Log Analytics Workspace."
   type        = string
@@ -36,3 +36,3 @@
 variable "log_analytics_workspace_retention_in_days" {
-  description = "Data retention period for the log analytics workspace."
+  description = "Data retention period for the Log Analytics Workspace."
   type        = number
@@ -41,3 +41,3 @@
 variable "management_activity_log_diagnostic_setting_name" {
-  description = "Name of the Management subscription activity log diagnostic setting."
+  description = "Name of the Management Subscription Activity Log Diagnostic Setting."
   type        = string
@@ -46,3 +46,3 @@
 variable "connectivity_activity_log_diagnostic_setting_name" {
-  description = "Name of the Connectivity subscription activity log diagnostic setting."
+  description = "Name of the Connectivity Subscription Activity Log Diagnostic Setting."
   type        = string
@@ -51,3 +51,3 @@
 variable "development_activity_log_diagnostic_setting_name" {
-  description = "Name of the Development subscription activity log diagnostic setting."
+  description = "Name of the Development Subscription Activity Log Diagnostic Setting."
   type        = string
```

## Section 2 — Description corrections

Section 1 approved. Section 2 awaits owner review.

```diff
--- bootstrap/variables.tf
+++ bootstrap/variables.tf
@@ -6,3 +6,3 @@
 variable "location" {
-  description = "Azure region where the Terraform backend resources will be deployed."
+  description = "Azure region where Terraform backend resources are deployed."
   type        = string
--- platform/monitoring/variables.tf
+++ platform/monitoring/variables.tf
@@ -31,3 +31,3 @@
 variable "log_analytics_workspace_sku" {
-  description = "Pricing SKU of the Log Analytics Workspace."
+  description = "SKU used by the Log Analytics Workspace."
   type        = string
@@ -36,3 +36,3 @@
 variable "log_analytics_workspace_retention_in_days" {
-  description = "Data retention period for the Log Analytics Workspace."
+  description = "Data retention period in days for the Log Analytics Workspace."
   type        = number
```

Static verification passed. Python compared all nine variables.tf files against their pre-Section 2 working copies. Only the three requested lines changed and each matches the supplied text exactly. All other bytes, including formatting and line endings, were preserved. Terraform was not run.

## Section 3 — Variable ordering

Sections 1 and 2 approved. Section 3 awaits owner review.

Moved the complete `resource_group_name` declaration before `location` in `bootstrap/variables.tf`.

```diff
--- bootstrap/variables.tf
+++ bootstrap/variables.tf
@@ -1,18 +1,18 @@
 variable "management_subscription_id" {
   description = "Azure Subscription ID used for the Management Subscription."
   type        = string
+}
+
+variable "resource_group_name" {
+  description = "Name of the Resource Group used for Terraform backend resources."
+  type        = string
+  default     = "rg-tfstate"
 }
 
 variable "location" {
   description = "Azure region where Terraform backend resources are deployed."
   type        = string
   default     = "eastus2"
-}
-
-variable "resource_group_name" {
-  description = "Name of the Resource Group used for Terraform backend resources."
-  type        = string
-  default     = "rg-tfstate"
 }
 
 variable "storage_account_name" {
```

Static verification passed. Python confirmed the saved order matches the approved sequence of Subscription ID, Resource Group name, location, Storage Account name and container name. All five declaration blocks and their whitespace matched the pre-Section 3 bytes exactly. Terraform was not run.

## Section 4 — Section comments and logical grouping

Sections 1–3 approved. Section 4 awaits owner review.

```diff
--- platform/management/variables.tf
+++ platform/management/variables.tf
@@ -1,5 +1,3 @@
-# Management
-
 variable "target_subscription_id" {
   description = "Azure Subscription ID used for the Development or Management Subscription."
   type        = string
--- platform/connectivity/variables.tf
+++ platform/connectivity/variables.tf
@@ -1,5 +1,3 @@
-# Connectivity
-
 variable "connectivity_subscription_id" {
   description = "Azure Subscription ID used for the Connectivity Subscription."
   type        = string
```

Static verification passed. Python compared all nine `variables.tf` files with their pre-Section 4 working copies. Only the two leading comments and the blank line after each were removed. All remaining bytes matched, preserving declarations, descriptions, ordering, logical grouping and formatting. Terraform was not run.

## Subscription capitalization in engineering principles

Added the rule to capitalize Subscription in Terraform variable descriptions and updated examples 1 and 4 under Variable Documentation in `docs/engineering-principles.md`. Static verification confirmed the exact requested wording and byte-for-byte preservation of all other content and formatting.
