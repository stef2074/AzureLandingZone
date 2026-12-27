variable "management_subscription_id" {
  description = "Azure Subscription ID used for the Management Subscription."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group used for Terraform backend resources."
  type        = string
  default     = "rg-tfstate"
}

variable "location" {
  description = "Azure region where Terraform backend resources are deployed."
  type        = string
  default     = "eastus2"
}

variable "storage_account_name" {
  description = "Globally unique name for the Terraform backend Storage Account."
  type        = string
}

variable "container_name" {
  description = "Name of the Blob Container used to store Terraform state files."
  type        = string
  default     = "tfstate"
}
