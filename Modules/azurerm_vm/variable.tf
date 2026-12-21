variable "vms" {
  description = "Map of Linux virtual machines to create"
  type = map(object({
    name                       = string
    location                   = string
    resource_group_name        = string
    subnet_id                  = string
    size                       = optional(string, "Standard_D2alds_v6")
    disk_controller_type       = optional(string, "NVMe")
    admin_username             = optional(string, "azureuser")
    admin_ssh_public_key       = string
    http_source_address_prefix = optional(string, "Internet")
    image_publisher            = optional(string, "Canonical")
    image_offer                = optional(string, "0001-com-ubuntu-server-jammy")
    image_sku                  = optional(string, "22_04-lts-gen2")
    image_version              = optional(string, "latest")
    tags                       = optional(map(string), {})
  }))
}
