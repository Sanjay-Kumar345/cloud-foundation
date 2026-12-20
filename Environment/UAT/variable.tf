variable "rg-name" {
  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
}

variable "vnet-config" {
  description = "Map of virtual networks for UAT"
  type = map(object({
    name          = string
    location      = string
    rg_key        = string
    address_space = list(string)
    tags          = optional(map(string), {})
  }))
}

variable "subnet-config" {
  description = "Map of subnets for UAT"
  type = map(object({
    name             = string
    rg_key           = string
    vnet_key         = string
    address_prefixes = list(string)
  }))
}

variable "vm-config" {
  description = "Map of Linux VMs for UAT"
  type = map(object({
    name           = string
    location       = string
    rg_key         = string
    subnet_key     = string
    size           = optional(string, "Standard_B2s")
    admin_username = optional(string, "azureuser")
    tags           = optional(map(string), {})
  }))
}

variable "admin_ssh_public_key" {
  description = "SSH public key used for Linux VM authentication (pass via TF_VAR_admin_ssh_public_key or terraform.tfvars)"
  type        = string
}
