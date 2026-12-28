variable "development_subscription_id" {
  description = "Azure Subscription ID used for the Development Subscription."
  type        = string
}

variable "connectivity_subscription_id" {
  description = "Azure Subscription ID used for the Connectivity Subscription."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group used for Development Landing Zone resources."
  type        = string
}

variable "connectivity_resource_group_name" {
  description = "Name of the Resource Group used for Platform Connectivity resources."
  type        = string
}

variable "location" {
  description = "Azure region where Development Landing Zone resources are deployed."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Development Landing Zone Virtual Network."
  type        = string
}

variable "hub_virtual_network_name" {
  description = "Name of the Platform Connectivity Virtual Network."
  type        = string
}

variable "virtual_network_address_space" {
  description = "Address space for the Development Landing Zone Virtual Network."
  type        = string
}

variable "development_subnet_name" {
  description = "Name of the Development Subnet."
  type        = string
}

variable "development_subnet_address_prefix" {
  description = "Address prefix for the Development Subnet."
  type        = string
}

variable "network_security_group_name" {
  description = "Name of the Network Security Group used for Development Landing Zone resources."
  type        = string
}

variable "route_table_name" {
  description = "Name of the Route Table used for Development Landing Zone resources."
  type        = string
}

variable "hub_to_development_peering_name" {
  description = "Name of the Virtual Network Peering from the Platform Connectivity hub to the Development Landing Zone."
  type        = string
}

variable "development_to_hub_peering_name" {
  description = "Name of the Virtual Network Peering from the Development Landing Zone to the Platform Connectivity hub."
  type        = string
}
