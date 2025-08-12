variable "resource_group_name" {
  description = "Name of the existing resource group"
  type        = string
  default     = "bootcamp-general-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "West Europe"
}

variable "vnets" {
  description = "Virtual networks configuration"
  type = map(object({
    address_space = list(string)
  }))
  default = {
    "vnet-frontend" = {
      address_space = ["10.1.0.0/16"]
    }
    "vnet-backend" = {
      address_space = ["10.2.0.0/16"]
    }
  }
}

variable "subnets" {
  description = "Subnets configuration"
  type = map(object({
    vnet_name        = string
    address_prefixes = list(string)
  }))
  default = {
    "frontend-subnet" = {
      vnet_name        = "vnet-frontend"
      address_prefixes = ["10.1.1.0/24"]
    }
    "backend-subnet" = {
      vnet_name        = "vnet-backend"
      address_prefixes = ["10.2.1.0/24"]
    }
  }
}

variable "nsgs" {
  description = "Network Security Groups configuration"
  type = map(object({
    rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
  default = {
    "nsg-frontend" = {
      rules = [
        {
          name                       = "Allow-HTTP"
          priority                   = 102
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        },
        {
          name                       = "Allow-SSH"
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      ]
    }
    "nsg-backend" = {
      rules = [
        {
          name                       = "Allow-PostgreSQL"
          priority                   = 301
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "5432"
          source_address_prefix      = "10.1.0.0/16"
          destination_address_prefix = "*"
        },
        {
          name                       = "Allow-SSH"
          priority                   = 300
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      ]
    }
  }
}

variable "vmss_config" {
  description = "VMSS configuration"
  type = map(object({
    subnet_name = string
    lb_type     = string
    nsg_name    = string
    custom_data = string
  }))
  default = {
    "vmss-frontend" = {
      subnet_name = "frontend-subnet"
      lb_type     = "frontend"
      nsg_name    = "nsg-frontend"
      custom_data = "scripts/frontend-init.sh"
    }
    "vmss-backend" = {
      subnet_name = "backend-subnet"
      lb_type     = "backend"
      nsg_name    = "nsg-backend"
      custom_data = "scripts/backend-init.sh"
    }
  }
}
