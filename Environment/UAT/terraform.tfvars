rg-name = {
  rg1 = {
    name     = "alpha-cloud-rg"
    location = "East US"
    tags = {
      environment = "UAT"
    }
  }
}

vnet-config = {
  vnet1 = {
    name          = "alpha-cloud-uat-vnet"
    location      = "East US"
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

vm-config = {
  vm1 = {
    name           = "alpha-cloud-uat-vm"
    location       = "East US"
    rg_key         = "rg1"
    subnet_key     = "subnet1"
    size           = "Standard_B2ls_v2"
    admin_username = "azureuser"
    tags = {
      environment = "UAT"
    }
  }
}
