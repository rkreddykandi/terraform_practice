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
