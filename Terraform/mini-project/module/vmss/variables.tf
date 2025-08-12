variable "vmss_name" {
  description = "Name of the Virtual Machine Scale Set"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "sku" {
  description = "SKU for the VMSS instances"
  type        = string
}

variable "instances" {
  description = "Number of instances in the scale set"
  type        = number
  default     = 2
}

variable "admin_username" {
  description = "Admin username for the VMSS"
  type        = string
}

variable "admin_password" {
  description = "Admin password for the VMSS"
  type        = string
  sensitive   = true
}

variable "subnet_id" {
  description = "ID of the subnet where VMSS will be deployed"
  type        = string
}

variable "image_publisher" {
  description = "Image publisher"
  type        = string
}

variable "image_offer" {
  description = "Image offer"
  type        = string
}

variable "image_sku" {
  description = "Image SKU"
  type        = string
}

variable "image_version" {
  description = "Image version"
  type        = string
}