data "azurerm_client_config" "current" {}

resource "random_password" "admin_password" {
  length  = 16
  special = true
}

resource "azurerm_key_vault" "main" {
  name                = "kv-${random_id.kv_suffix.hex}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    secret_permissions = [
      "Delete",
      "Get",
      "List",
      "Set",
      "Recover",  
      "Purge"     
    ]
  }
}

resource "random_id" "kv_suffix" {
  byte_length = 4
}

resource "azurerm_key_vault_secret" "admin_password" {
  name         = "admin-password"
  value        = random_password.admin_password.result
  key_vault_id = azurerm_key_vault.main.id
}