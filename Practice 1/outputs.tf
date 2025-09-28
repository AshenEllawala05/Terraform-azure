output "resource_group_name" {
  description = "The name of the resource group"
  value       = azurerm_resource_group.rg_name.name
}

output "resource_group_location" {
  description = "The location of the resource group"
  value       = azurerm_resource_group.rg_name.location
}


output "storage_account_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.storage-acct.name
  
}

output "container_name" {
  description = "The name of the storage container"
  value       = azurerm_storage_container.blob-container.name
}

output "frontend_subnet_id" {
  description = "The ID of the frontend subnet"
  value       = azurerm_subnet.frontend.id
}

output "backend_subnet_id" {
  description = "The ID of the backend subnet"
  value       = azurerm_subnet.backend.id
}

