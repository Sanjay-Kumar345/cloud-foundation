rg-name = {
  rg1 = {
    name     = "alpha-cloud-rg-QA"
    location = "West US"
    tags = {
      environment = "QA"
    }
  }
}

vnet-config = {
  vnet1 = {
    name          = "alpha-cloud-qa-vnet"
    location      = "West US"
    rg_key        = "rg1"
    address_space = ["10.1.0.0/16"]
    tags = {
      environment = "QA"
    }
  }
}

subnet-config = {
  subnet1 = {
    name             = "alpha-cloud-qa-subnet"
    rg_key           = "rg1"
    vnet_key         = "vnet1"
    address_prefixes = ["10.1.1.0/24"]
  }
}

kv-config = {
  kv1 = {
    name                     = "alpha-kv-qa-5671792"
    location                 = "West US"
    rg_key                   = "rg1"
    purge_protection_enabled = false
    admin_username           = "azureuser"
    tags = {
      environment = "QA"
    }
  }
}

vm-config = {
  vm1 = {
    name       = "alpha-cloud-qa-vm"
    location   = "West US"
    rg_key     = "rg1"
    subnet_key = "subnet1"
    kv_key     = "kv1"
    size       = "Standard_D2alds_v6"
    tags = {
      environment = "QA"
    }
  }
}

