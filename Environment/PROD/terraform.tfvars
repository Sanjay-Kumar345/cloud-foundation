rg-name = {
  rg1 = {
    name     = "alpha-cloud-rg-prod"
    location = "East US"
    tags = {
      environment = "PROD"
    }
  }
}

vnet-config = {
  vnet1 = {
    name          = "alpha-cloud-prod-vnet"
    location      = "East US"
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

vm-config = {
  vm1 = {
    name           = "alpha-cloud-prod-vm"
    location       = "East US"
    rg_key         = "rg1"
    subnet_key     = "subnet1"
    size           = "Standard_B2ls_v2"
    admin_username = "azureuser"
    tags = {
      environment = "PROD"
    }
  }
}
