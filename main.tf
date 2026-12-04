terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # The state file name (key) is passed at init time, one per environment
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstateanirudh123"
    container_name       = "tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
  use_oidc = true
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-tfpipeline-${var.env}"
  location = var.location

  tags = {
    environment = var.env
    managed_by  = "terraform"
  }
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-tfpipeline-${var.env}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = [var.vnet_address_space]
}