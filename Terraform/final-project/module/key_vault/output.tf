output "key_vault_name" {
  description = "Name of the Key Vault"
  value       = azurerm_key_vault.main.name
}

output "admin_password" {
  description = "Admin password from Key Vault"
  value       = random_password.admin_password.result
  sensitive   = true
}

