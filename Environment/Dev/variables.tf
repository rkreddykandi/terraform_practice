variable "subscription_id" {
  type = string
}
variable "resource_group_name" {
  //type        = string

  type = map(object({
    name     = string
    location = string
    tag      = map(string)
  }))
  default = {}
}
variable "vnets" {
  type = map(object({
    name               = string
    location           = string
    address_space      = list(string)
    resource_group_key = string
    tags               = map(string)
  }))
  default = {}
}

variable "subnets" {
  type = map(object({
    name               = string
    address_prefixes   = list(string)
    resource_group_key = string
    vnet_key           = string
  }))
  default = {}
}


variable "storage_accounts" {
  type = map(object({
    name                     = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    account_kind             = string
    resource_group_key       = string
    tags                     = map(string)
  }))
  default = {}
}

variable "storage_containers" {
  type = map(object({
    name                  = string
    storage_account_key   = string
    container_access_type = optional(string, "private")
  }))
  default = {}
}
