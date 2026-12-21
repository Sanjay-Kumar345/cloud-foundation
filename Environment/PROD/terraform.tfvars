rg-name = {
  rg1 = {
    name     = "alpha-cloud-rg-prod"
    location = "West US"
    tags = {
      environment = "PROD"
    }
  }
}

vnet-config = {
  vnet1 = {
    name          = "alpha-cloud-prod-vnet"
    location      = "West US"
    rg_key        = "rg1"
    address_space = ["10.2.0.0/16"]
    tags = {
      environment = "PROD"
    }
  }
}

subnet-config = {
  subnet1 = {
    name             = "alpha-cloud-prod-subnet"
    rg_key           = "rg1"
    vnet_key         = "vnet1"
    address_prefixes = ["10.2.1.0/24"]
  }
}

kv-config = {
  kv1 = {
    name                     = "alpha-kv-prod-5671792"
    location                 = "West US"
    rg_key                   = "rg1"
    purge_protection_enabled = false
    admin_username           = "azureuser"
    tags = {
      environment = "PROD"
    }
  }
}

vm-config = {
  vm1 = {
    name       = "alpha-cloud-prod-vm"
    location   = "West US"
    rg_key     = "rg1"
    subnet_key = "subnet1"
    kv_key     = "kv1"
    size       = "Standard_D2alds_v6"
    tags = {
      environment = "PROD"
    }
  }
}
