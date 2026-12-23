variable "container_name" {
  type        = string
  description = "Name of the storage container"
}

variable "storage_account_id" {
  type        = string
  description = "ID of the storage account where the container will be created"
}

variable "container_access_type" {
  type        = string
  default     = "private"
  description = "Access level for the container (private, blob, container)"
}
