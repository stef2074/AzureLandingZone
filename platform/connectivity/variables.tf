variable "connectivity_subscription_id" {
  description = "Azure Subscription ID used for the Connectivity Subscription."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group used for Platform Connectivity resources."
  type        = string
}

variable "location" {
  description = "Azure region where Platform Connectivity resources are deployed."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Platform Connectivity Virtual Network."
  type        = string
}

variable "virtual_network_address_space" {
  description = "Address space for the Platform Connectivity Virtual Network."
  type        = string
}

variable "gateway_subnet_name" {
  description = "Name of the Gateway Subnet."
  type        = string
}

variable "gateway_subnet_address_prefix" {
  description = "Address prefix for the Gateway Subnet."
  type        = string
}

variable "shared_services_subnet_name" {
  description = "Name of the Shared Services Subnet."
  type        = string
}

variable "shared_services_subnet_address_prefix" {
  description = "Address prefix for the Shared Services Subnet."
  type        = string
}

variable "network_security_group_name" {
  description = "Name of the Network Security Group used for Platform Connectivity resources."
  type        = string
}

variable "route_table_name" {
  description = "Name of the Route Table used for Platform Connectivity resources."
  type        = string
}
