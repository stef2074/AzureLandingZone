variable "tenant_root_group_id" {
  description = "Azure resource ID of the existing Tenant Root Management Group."
  type        = string
}

variable "management_subscription_id" {
  description = "Azure Subscription ID assigned to the Management Group named Management."
  type        = string
}

variable "connectivity_subscription_id" {
  description = "Azure Subscription ID assigned to the Connectivity Management Group."
  type        = string
}

variable "development_subscription_id" {
  description = "Azure Subscription ID assigned to the Development Management Group."
  type        = string
}
