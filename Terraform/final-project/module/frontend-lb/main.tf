resource "azurerm_public_ip" "main" {
  name                = "public-ip-gloria"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_lb" "main" {
  name                = "lb-frontend"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.main.id
  }
}

resource "azurerm_lb_backend_address_pool" "main" {
  loadbalancer_id = azurerm_lb.main.id
  name            = "backend-pool"
}

resource "azurerm_lb_probe" "main" {
  loadbalancer_id = azurerm_lb.main.id
  name            = "http-health-probe"
  protocol        = "Tcp"
  port            = 80
}

resource "azurerm_lb_rule" "main" {
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "http-rule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "frontend-ip"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.main.id]
  probe_id                       = azurerm_lb_probe.main.id
  disable_outbound_snat          = true
}

resource "azurerm_lb_nat_rule" "ssh" {
  count                          = 2
  resource_group_name            = var.resource_group_name
  loadbalancer_id                = azurerm_lb.main.id
  name                           = "ssh-${count.index}"
  protocol                       = "Tcp"
  frontend_port                  = 5000 + count.index
  backend_port                   = 22
  frontend_ip_configuration_name = "frontend-ip"
}

resource "azurerm_lb_outbound_rule" "main" {
  name            = "outbound-rule"
  loadbalancer_id = azurerm_lb.main.id
  protocol        = "All"

  backend_address_pool_id = azurerm_lb_backend_address_pool.main.id

  frontend_ip_configuration {
    name = "frontend-ip"
  }
}