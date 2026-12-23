module "resource_group" {

  //count = var.create_resource_group ? 1 : 0
  for_each = var.resource_group_name
  source   = "../../Modules/resource_group"

  //subscription_id = var.subscription_id
  # for_each = var.resource_group_name
  # azurerm_resource_group_name = var.resource_group_name
  # azurerm_location = var.location

  # tags = {
  #     stage = var.Environment
  # }
  resource_group_name = each.value.name
  location            = each.value.location

  tags = each.value.tag
  //tags = merge(var.common_tags, each.value.tag)
}


module "vnet" {
  for_each = var.vnets
  source   = "../../Modules/vnet"

  vnet_name           = each.value.name
  location            = each.value.location
  address_space       = each.value.address_space
  resource_group_name = module.resource_group[each.value.resource_group_key].resource_group_name
  tags                = each.value.tags
}


module "subnet" {
  for_each = var.subnets
  source   = "../../Modules/subnet"

  subnet_name          = each.value.name
  address_prefixes     = each.value.address_prefixes
  resource_group_name  = module.resource_group[each.value.resource_group_key].resource_group_name
  virtual_network_name = module.vnet[each.value.vnet_key].vnet_name
}


module "storage_account" {
  for_each = var.storage_accounts
  source   = "../../Modules/storage_account"

  storage_account_name     = each.value.name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  account_kind             = each.value.account_kind
  resource_group_name      = module.resource_group[each.value.resource_group_key].resource_group_name
  tags                     = each.value.tags
}

module "storage_container" {
  for_each = var.storage_containers
  source   = "../../Modules/storage_container"

  container_name        = each.value.name
  storage_account_id    = module.storage_account[each.value.storage_account_key].storage_account_id
  container_access_type = each.value.container_access_type
}
