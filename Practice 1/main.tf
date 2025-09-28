terraform {
    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = ">= 3.0.0"
        }
    }
  
}

provider "azurerm" {
    features {}
    subscription_id = "a07c6700-ce80-4555-8133-fae3aa7719fa"
}

// Create a resource group
resource "azurerm_resource_group" "rg_name" {
    name = var.rg_name
    location = var.location
}

// Create a storage account
resource "azurerm_storage_account" "storage-acct" {
  name                     = "stacct${lower(var.rg_name)}"
  resource_group_name      = azurerm_resource_group.rg_name.name
  location                 = azurerm_resource_group.rg_name.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

}

// Create a Container in the storage account
resource "azurerm_storage_container" "blob-container" {
  name                  = "blobmycontainer${lower(var.rg_name)}"
  storage_account_id    = azurerm_storage_account.storage-acct.id
  container_access_type = "private"
}

// Create a Network + Subnets
resource "azurerm_virtual_network" "myVnet" {
  name                = "myVnet${lower(var.rg_name)}"
  location            = azurerm_resource_group.rg_name.location
  resource_group_name = azurerm_resource_group.rg_name.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "frontend" {
  name                 = "frontendsubnet${lower(var.rg_name)}"
  resource_group_name  = azurerm_resource_group.rg_name.name
  virtual_network_name = azurerm_virtual_network.myVnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "backend" {
  name                 = "backendsubnet${lower(var.rg_name)}"
  resource_group_name  = azurerm_resource_group.rg_name.name
  virtual_network_name = azurerm_virtual_network.myVnet.name
  address_prefixes     = ["10.0.2.0/24"]
}