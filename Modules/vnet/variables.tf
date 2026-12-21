variable "vnet_name" {
  type        = string
  description = "The name of the Virtual Network"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where the VNet will be created"
}

variable "location" {
  type        = string
  description = "The Azure region for the Virtual Network"
}

variable "address_space" {
  type        = list(string)
  description = "The address space used by the Virtual Network (e.g., [\"10.0.0.0/16\"])"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to assign to the Virtual Network"
}
