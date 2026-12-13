variable "resource_group_name" { type = string }
variable "location" { type = string }

resource "azurerm_virtual_wan" "enterprise" {
  name                = "vwan-enterprise-${var.location}"
  resource_group_name = var.resource_group_name
  location            = var.location
  type                = "Standard"
}

resource "azurerm_virtual_hub" "regional" {
  name                = "vhub-${var.location}"
  resource_group_name = var.resource_group_name
  location            = var.location
  virtual_wan_id      = azurerm_virtual_wan.enterprise.id
  address_prefix      = "10.100.0.0/23"
}

output "virtual_hub_id" {
  value = azurerm_virtual_hub.regional.id
}
