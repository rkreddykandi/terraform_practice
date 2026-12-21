output "resource_group_name" {
  value = {
    for rg_key, rg_value in module.resource_group :
    rg_key => rg_value.resource_group_name
  }
}

output "resource_group_location" {
  value = {
    for rg_key, rg_value in module.resource_group :
    rg_key => rg_value.location
  }
}

output "resource_group_tags" {
  value = {
    for rg_key, rg_value in module.resource_group :
    rg_key => rg_value.tags
  }
}
