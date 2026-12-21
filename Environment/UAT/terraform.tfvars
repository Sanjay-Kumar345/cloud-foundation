rg-name = {
  rg1 = {
    name     = "alpha-cloud-rg"
    location = "West US"
    tags = {
      environment = "UAT"
    }
  }
}

vnet-config = {
  vnet1 = {
    name          = "alpha-cloud-uat-vnet"
    location      = "West US"
    rg_key        = "rg1"
    address_space = ["10.0.0.0/16"]
    tags = {
      environment = "UAT"
    }
  }
}

subnet-config = {
  subnet1 = {
    name             = "alpha-cloud-uat-subnet"
    rg_key           = "rg1"
    vnet_key         = "vnet1"
    address_prefixes = ["10.0.1.0/24"]
  }
}

kv-config = {
  kv1 = {
    name                     = "alpha-kv-uat-5671792"
    location                 = "West US"
    rg_key                   = "rg1"
    purge_protection_enabled = false
    admin_username           = "azureuser"
    tags = {
      environment = "UAT"
    }
  }
}

vm-config = {
  vm1 = {
    name       = "alpha-cloud-uat-vm"
    location   = "West US"
    rg_key     = "rg1"
    subnet_key = "subnet1"
    kv_key     = "kv1"
    size       = "Standard_D2alds_v6"
    tags = {
      environment = "UAT"
    }
  }
}
