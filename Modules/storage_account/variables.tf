variable "storage_account_name" {
  type        = string
  description = "Globally unique storage account name (3-24 lowercase letters and numbers)"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where the storage account will be created"
}

variable "location" {
  type        = string
  description = "The Azure region for the storage account"
}

variable "account_tier" {
  type        = string
  default     = "Standard"
  description = "Defines the Tier to use for this storage account (Standard or Premium)"
}

variable "account_replication_type" {
  type        = string
  default     = "LRS"
  description = "Defines the type of replication (LRS, GRS, RAGRS, ZRS, GZRS, RAGZRS)"
}

variable "account_kind" {
  type        = string
  default     = "StorageV2"
  description = "Defines the Kind of account (StorageV2 for GPv2)"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to assign to the storage account"
}
