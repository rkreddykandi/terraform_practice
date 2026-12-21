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