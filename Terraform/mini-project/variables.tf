variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-gloria-speci"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westeurope"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "admin_username" {
  description = "Admin username for VMSS"
  type        = string
  default     = "azureuser"
}

variable "vmss_sku" {
  description = "SKU for the VMSS instances"
  type        = string
  default     = "Standard_A1_v2"  
}

variable "image_publisher" {
  description = "Image publisher"
  type        = string
  default     = "Canonical"
}

variable "image_offer" {
  description = "Image offer"
  type        = string
  default     = "0001-com-ubuntu-server-focal"
}

variable "image_sku" {
  description = "Image SKU"
  type        = string
  default     = "20_04-lts"
}

variable "image_version" {
  description = "Image version"
  type        = string
  default     = "latest"
}