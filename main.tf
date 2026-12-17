terraform {
  required_version = "1.17.3"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

    subscription_id = var.subscription_id
}

data "azurerm_resource_group" "existing_rg" {
  name = var.resource_group_name
}

resource "azurerm_storage_account" "stac" {
  name                     = "stactfstate9842a"
  resource_group_name      = data.azurerm_resource_group.existing_rg.name
  location                 = data.azurerm_resource_group.existing_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# storage container
resource "azurerm_storage_container" "tfcontainer" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.stac.id
  container_access_type = "private"
}