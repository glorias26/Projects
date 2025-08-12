output "vmss_names" {
  description = "Names of the created VMSS instances"
  value       = [for vmss in module.vmss : vmss.vmss_name]
}

output "key_vault_name" {
  description = "Name of the created Key Vault"
  value       = module.key_vault.key_vault_name
}

output "key_vault_uri" {
  description = "URI of the Key Vault"
  value       = module.key_vault.key_vault_uri 
}

output "admin_username" {
  description = "Admin username for VMSS"
  value       = var.admin_username
}

output "vnet_name" {
  description = "Name of the created virtual network"
  value       = module.vnet.vnet_name
}

output "subnet_id" {
  description = "ID of the created subnet"
  value       = module.subnet.subnet_id
}