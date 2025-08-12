variable "vmss_name" {
  description = "Name of the VMSS"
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

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
}

variable "load_balancer_backend_address_pool_ids" {
  description = "IDs of the load balancer backend address pools"
  type        = list(string)
}

variable "admin_password" {
  description = "Admin password for the VMSS"
  type        = string
  sensitive   = true
}

variable "nsg_id" {
  description = "ID of the network security group"
  type        = string
}

variable "custom_data" {
  description = "Path to custom data script"
  type        = string
}
