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

output "vnet_details" {
  value = {
    for vnet_key, vnet_value in module.vnet : vnet_key => {
      id   = vnet_value.vnet_id
      name = vnet_value.vnet_name
    }
  }
}


output "subnet_details" {
  value = {
    for subnet_key, subnet_value in module.subnet : subnet_key => {
      id   = subnet_value.subnet_id
      name = subnet_value.subnet_name
    }
  }
}

output "storage_account_details" {
  value = {
    for sa_key, sa_value in module.storage_account : sa_key => {
      id            = sa_value.storage_account_id
      name          = sa_value.storage_account_name
      blob_endpoint = sa_value.primary_blob_endpoint

    }
  }
}

output "storage_container_details" {
  value = {
    for sc_key, sc_value in module.storage_container : sc_key => {
      id   = sc_value.container_id
      name = sc_value.container_name
    }
  }
}