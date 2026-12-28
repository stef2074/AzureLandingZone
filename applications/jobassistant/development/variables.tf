variable "development_subscription_id" {
  description = "Azure Subscription ID used for the Development Subscription."
  type        = string
}

variable "management_subscription_id" {
  description = "Azure Subscription ID used for the Management Subscription."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group used for the JobAssistant application."
  type        = string
}

variable "monitoring_resource_group_name" {
  description = "Name of the Resource Group used for monitoring resources."
  type        = string
}

variable "location" {
  description = "Azure region where JobAssistant application resources are deployed."
  type        = string
}

variable "app_service_plan_name" {
  description = "Name of the App Service Plan used for the JobAssistant application."
  type        = string
}

variable "app_service_plan_os_type" {
  description = "Operating system used by the App Service Plan."
  type        = string
}

variable "app_service_plan_sku_name" {
  description = "SKU used by the App Service Plan."
  type        = string
}

variable "app_service_name" {
  description = "Name of the App Service used for the JobAssistant application."
  type        = string
}

variable "app_service_dotnet_version" {
  description = "Version of .NET used by the App Service."
  type        = string
}

variable "app_service_sqlite_database_path" {
  description = "Persistent SQLite database path used by the JobAssistant App Service."
  type        = string
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics Workspace."
  type        = string
}
