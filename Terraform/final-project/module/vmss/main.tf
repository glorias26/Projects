resource "azurerm_linux_virtual_machine_scale_set" "main" {
  name                            = var.vmss_name
  resource_group_name             = var.resource_group_name
  location                        = var.location
  sku                             = "Standard_D2s_v3"
  instances                       = 2
  admin_username                  = "gloria"
  admin_password                  = var.admin_password
  disable_password_authentication = false

  custom_data = base64encode(file(var.custom_data))

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  os_disk {
    storage_account_type = "Premium_LRS"
    caching              = "ReadWrite"
  }

  network_interface {
    name    = "nic"
    primary = true

    network_security_group_id = var.nsg_id

    ip_configuration {
      name                                   = "internal"
      primary                                = true
      subnet_id                              = var.subnet_id
      load_balancer_backend_address_pool_ids = var.load_balancer_backend_address_pool_ids
    }
  }
}