locals {
  # Resource naming
  vnet_name      = "vnet-gloria"
  subnet_name    = "subnet-gloria"
  nsg_name       = "nsg-gloria"
  key_vault_name = "kv-gloria-${random_string.suffix.result}"


  
  # VMSS configuration with for_each
  vm_scale_sets = {
    vmss1 = {
      name      = "vmss-gloria-01"
      instances = 2
    }
    vmss2 = {
      name      = "vmss-gloria-02"
      instances = 2
    }
  }
}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}