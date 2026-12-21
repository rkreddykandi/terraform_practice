variable "subnet_name" {
  type        = string
  description = "The name of the subnet"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group containing the Virtual Network"
}

variable "virtual_network_name" {
  type        = string
  description = "The name of the Virtual Network where the subnet will be created"
}

variable "address_prefixes" {
  type        = list(string)
  description = "The address prefixes to use for the subnet (e.g., [\"10.0.1.0/24\"])"
}
