terraform {
  backend "azurerm" {
    subscription_id      = "0decc601-03a9-429a-b413-f056fecc9195"
    resource_group_name  = "bootcamp-general-rg"
    storage_account_name = "devopsbootcampstate"
    container_name       = "gloria-tfstate"
    key                  = "gloria_terraform.tfstate"
    use_azuread_auth     = true
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.30.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "0decc601-03a9-429a-b413-f056fecc9195"
  features {}
}

resource "random_password" "vmss_admin_password" {
  length  = 16
  special = true
  upper   = true
  lower   = true
  numeric = true
}

# Vnet Module
module "vnet" {
  source = "./module/vnet"
  
  vnet_name           = local.vnet_name
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name
}

# Subnet Module
module "subnet" {
  source = "./module/subnet"
  
  subnet_name          = local.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = module.vnet.vnet_name
  address_prefixes     = var.subnet_address_prefixes
}

# NSG Module
module "nsg" {
  source = "./module/nsg"
  
  nsg_name            = local.nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name
}

# Key Vault Module
module "key_vault" {
  source = "./module/key_vault"
  
  key_vault_name      = local.key_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  object_id           = data.azurerm_client_config.current.object_id
  admin_password      = random_password.vmss_admin_password.result
}

# VMSS Module with for_each
module "vmss" {
  source   = "./module/vmss"
  for_each = local.vm_scale_sets
  
  vmss_name           = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  admin_username      = var.admin_username
  admin_password      = random_password.vmss_admin_password.result
  instances           = each.value.instances
  sku                 = var.vmss_sku
  subnet_id           = module.subnet.subnet_id
  
  # Image reference
  image_publisher = var.image_publisher
  image_offer     = var.image_offer
  image_sku       = var.image_sku
  image_version   = var.image_version
}