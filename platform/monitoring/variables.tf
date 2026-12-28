variable "management_subscription_id" {
  description = "Azure Subscription ID used for the Management Subscription."
  type        = string
}

variable "connectivity_subscription_id" {
  description = "Azure Subscription ID used for the Connectivity Subscription."
  type        = string
}

variable "development_subscription_id" {
  description = "Azure Subscription ID used for the Development Subscription."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group used for monitoring resources."
  type        = string
}

variable "location" {
  description = "Azure region where monitoring resources are deployed."
  type        = string
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace."
  type        = string
}

variable "log_analytics_workspace_sku" {
  description = "SKU used by the Log Analytics Workspace."
  type        = string
}

variable "log_analytics_workspace_retention_in_days" {
  description = "Data retention period in days for the Log Analytics Workspace."
  type        = number
}

variable "management_activity_log_diagnostic_setting_name" {
  description = "Name of the Management Subscription Activity Log Diagnostic Setting."
  type        = string
}

variable "connectivity_activity_log_diagnostic_setting_name" {
  description = "Name of the Connectivity Subscription Activity Log Diagnostic Setting."
  type        = string
}

variable "development_activity_log_diagnostic_setting_name" {
  description = "Name of the Development Subscription Activity Log Diagnostic Setting."
  type        = string
}
