# locals {


#   vm_sku         = "Standard_D2s_v3"
#   vm_instances   = 2
#   admin_username = "gloria"


#   vnets = {
#     "vnet-frontend" = {
#       address_space = ["10.1.0.0/16"]
#     }
#     "vnet-backend" = {
#       address_space = ["10.2.0.0/16"]
#     }
#   }

#   subnets = {
#     "frontend-subnet" = {
#       vnet_name        = "vnet-frontend"
#       address_prefixes = ["10.1.1.0/24"]
#     }
#     "backend-subnet" = {
#       vnet_name        = "vnet-backend"
#       address_prefixes = ["10.2.1.0/24"]
#     }
#   }

#   nsgs = {
#     "nsg-frontend" = {
#       rules = [
#         {
#           name                       = "Allow-HTTP"
#           priority                   = 102
#           direction                  = "Inbound"
#           access                     = "Allow"
#           protocol                   = "Tcp"
#           source_port_range          = "*"
#           destination_port_range     = "80"
#           source_address_prefix      = "*"
#           destination_address_prefix = "*"
#         },
#         {
#           name                       = "Allow-SSH"
#           priority                   = 100
#           direction                  = "Inbound"
#           access                     = "Allow"
#           protocol                   = "Tcp"
#           source_port_range          = "*"
#           destination_port_range     = "22"
#           source_address_prefix      = "*"
#           destination_address_prefix = "*"
#         }
#       ]
#     }
#     "nsg-backend" = {
#       rules = [
#         {
#           name                       = "Allow-PostgreSQL"
#           priority                   = 301
#           direction                  = "Inbound"
#           access                     = "Allow"
#           protocol                   = "Tcp"
#           source_port_range          = "*"
#           destination_port_range     = "5432"
#           source_address_prefix      = "10.1.0.0/16"
#           destination_address_prefix = "*"
#         },
#         {
#           name                       = "Allow-SSH"
#           priority                   = 300
#           direction                  = "Inbound"
#           access                     = "Allow"
#           protocol                   = "Tcp"
#           source_port_range          = "*"
#           destination_port_range     = "22"
#           source_address_prefix      = "*"
#           destination_address_prefix = "*"
#         }
#       ]
#     }
#   }

#   vmss_config = {
#     "vmss-frontend" = {
#       subnet_name = "frontend-subnet"
#       lb_type     = "frontend"
#       nsg_name    = "nsg-frontend"
#       custom_data = "scripts/frontend-init.sh"
#     }
#     "vmss-backend" = {
#       subnet_name = "backend-subnet"
#       lb_type     = "backend"
#       nsg_name    = "nsg-backend"
#       custom_data = "scripts/backend-init.sh"
#     }
#   }
# }