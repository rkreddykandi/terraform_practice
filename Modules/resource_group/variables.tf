variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
   type        = string
   description = "The location/region where the resource group is created."
}

variable "tags" {
   type        = map(string)
   default     = {}
   description = "A mapping of tags to assign to the resource."
}