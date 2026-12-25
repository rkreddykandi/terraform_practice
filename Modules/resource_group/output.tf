output "resource_group_name" {
  description = "The name of the created resource group"
  value       = azurerm_resource_group.rg.name
}

output "location" {
  description = "The Azure region of the created resource group"
  value       = azurerm_resource_group.rg.location
}

output "tags" {
  description = "The tags assigned to the created resource group"
  value       = azurerm_resource_group.rg.tags
}