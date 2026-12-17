output "storage_account_id" {
  value = azurerm_storage_account.stac.id
}

output "storage_account_name" {
  value = azurerm_storage_account.stac.name
}

output "resource_group_name" {
  value = data.azurerm_resource_group.existing_rg.name
}

output "container_name" {
  value = azurerm_storage_container.tfcontainer.name
}