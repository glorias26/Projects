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

  features {
    
    key_vault {
      purge_soft_delete_on_destroy = true     #hard delete KV 
    }
}
}


# Data source for existing resource group
data "azurerm_resource_group" "main" {
  name = var.resource_group_name
}

# VNets
module "vnet" {
  source = "./module/vnet"

  for_each = var.vnets

  vnet_name           = each.key
  address_space       = each.value.address_space
  location            = var.location
  resource_group_name = data.azurerm_resource_group.main.name
}

# Subnets
module "subnet" {
  source = "./module/subnet"

  for_each = var.subnets

  subnet_name          = each.key
  resource_group_name  = data.azurerm_resource_group.main.name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.address_prefixes

  depends_on = [module.vnet]
}

# VNet Peering
module "peering" {
  source = "./module/peering"

  resource_group_name = data.azurerm_resource_group.main.name
  vnet_frontend_name  = "vnet-frontend"
  vnet_backend_name   = "vnet-backend"

  depends_on = [module.vnet]
}

# Key Vault
module "key_vault" {
  source = "./module/key_vault"

  resource_group_name = data.azurerm_resource_group.main.name
  location            = var.location
}

# NSGs
module "nsg" {
  source = "./module/nsg"

  for_each = var.nsgs

  nsg_name            = each.key
  location            = var.location
  resource_group_name = data.azurerm_resource_group.main.name
  security_rules      = each.value.rules
}

# Frontend Load Balancer
module "frontend_lb" {
  source = "./module/frontend-lb"

  resource_group_name = data.azurerm_resource_group.main.name
  location            = var.location
}

# Backend Load Balancer
module "backend_lb" {
  source = "./module/backend-lb"

  resource_group_name = data.azurerm_resource_group.main.name
  location            = var.location
  subnet_id           = module.subnet["backend-subnet"].subnet_id
}

# VMSS
module "vmss" {
  source = "./module/vmss"

  for_each = var.vmss_config

  vmss_name                              = each.key
  resource_group_name                    = data.azurerm_resource_group.main.name
  location                               = var.location
  subnet_id                              = module.subnet[each.value.subnet_name].subnet_id
  load_balancer_backend_address_pool_ids = each.value.lb_type == "frontend" ? [module.frontend_lb.backend_address_pool_id] : [module.backend_lb.backend_address_pool_id]
  admin_password                         = module.key_vault.admin_password
  nsg_id                                 = module.nsg[each.value.nsg_name].nsg_id
  custom_data                            = each.value.custom_data
}
