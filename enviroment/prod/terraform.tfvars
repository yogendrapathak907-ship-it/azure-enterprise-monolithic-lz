rgs = {
  rg1 = {
    name       = "rg-milan-prod"
    location   = "malaysiawest"
    managed_by = "terraform"
  }
}

vnets = {
  vnet1 = {
    name                = "vnet-milan-prod"
    resource_group_name = "rg-milan-prod"
    location            = "malaysiawest"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-subnet-prod"
    resource_group_name  = "rg-milan-prod"
    virtual_network_name = "vnet-milan-prod"
    address_prefixes     = ["10.0.1.0/24"]
  }

  subnet2 = {
    name                 = "backend-subnet-prod"
    resource_group_name  = "rg-milan-prod"
    virtual_network_name = "vnet-milan-prod"
    address_prefixes     = ["10.0.2.0/24"]
  }

  subnet3 = {
    name                 = "database-subnet-prod"
    resource_group_name  = "rg-milan-prod"
    virtual_network_name = "vnet-milan-prod"
    address_prefixes     = ["10.0.3.0/24"]
  }

    bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-milan-prod"
    virtual_network_name = "vnet-milan-prod"
    address_prefixes     = ["10.0.10.0/26"]
  }
}

public_ips = {
   bastion = {
    name                = "pip-bastion-prod"
    resource_group_name = "rg-milan-prod"
    location            = "malaysiawest"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

vms = {
  vm1 = {
    nic_name             = "nic-frontend-vm-prod"
    location             = "malaysiawest"
    resource_group_name  = "rg-milan-prod"
    subnet_name          = "frontend-subnet-prod"
    virtual_network_name = "vnet-milan-prod"
    pip_name             = "pip-frontend-vm-prod"

    vm_name        = "frontend-vm-prod"
    vm_size        = "Standard_D2s_v3"
    admin_username = "azureusers"
    admin_password = "OKPokpc6S*!@1234"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }

  vm2 = {
    nic_name             = "nic-backend-vm-prod"
    location             = "malaysiawest"
    resource_group_name  = "rg-milan-prod"
    subnet_name          = "backend-subnet-prod"
    virtual_network_name = "vnet-milan-prod"
    pip_name             = "pip-backend-vm-prod"

    vm_name        = "backend-vm-prod"
    vm_size        = "Standard_D2s_v3"
    admin_username = "azureusers"
    admin_password = "OKPokpc6S*!@1234"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }

  vm3 = {
    nic_name             = "nic-database-vm-prod"
    location             = "malaysiawest"
    resource_group_name  = "rg-milan-prod"
    subnet_name          = "database-subnet-prod"
    virtual_network_name = "vnet-milan-prod"
    pip_name             = "pip-database-vm-prod"

    vm_name        = "database-vm-prod"
    vm_size        = "Standard_D2s_v3"
    admin_username = "azureusers"
    admin_password = "OKPokpc6S*!@1234"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }
}