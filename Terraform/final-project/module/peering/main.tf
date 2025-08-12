data "azurerm_virtual_network" "frontend" {
  name                = var.vnet_frontend_name
  resource_group_name = var.resource_group_name
}

data "azurerm_virtual_network" "backend" {
  name                = var.vnet_backend_name
  resource_group_name = var.resource_group_name
}

resource "azurerm_virtual_network_peering" "frontend_to_backend" {
  name                      = "frontend-to-backend"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = data.azurerm_virtual_network.frontend.name
  remote_virtual_network_id = data.azurerm_virtual_network.backend.id
}

resource "azurerm_virtual_network_peering" "backend_to_frontend" {
  name                      = "backend-to-frontend"
  resource_group_name       = var.resource_group_name
  virtual_network_name      = data.azurerm_virtual_network.backend.name
  remote_virtual_network_id = data.azurerm_virtual_network.frontend.id
}