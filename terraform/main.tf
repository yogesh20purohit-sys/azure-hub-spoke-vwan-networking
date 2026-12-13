terraform {
  required_version = ">= 1.7.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.110"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

variable "subscription_id" {
  type = string
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "enable_vwan" {
  type    = bool
  default = false
}

resource "azurerm_resource_group" "connectivity" {
  name     = "rg-connectivity-hub-${var.location}"
  location = var.location
}

module "hub_firewall" {
  source              = "./modules/hub-firewall"
  resource_group_name = azurerm_resource_group.connectivity.name
  location            = var.location
  hub_address_space   = ["10.0.0.0/16"]
}

module "private_dns" {
  source              = "./modules/private-dns-endpoints"
  resource_group_name = azurerm_resource_group.connectivity.name
  hub_vnet_id         = module.hub_firewall.hub_vnet_id
}

module "vwan" {
  count               = var.enable_vwan ? 1 : 0
  source              = "./modules/vwan-hub"
  resource_group_name = azurerm_resource_group.connectivity.name
  location            = var.location
}
