rgs = {
  rg1 = {
    name       = "rg-milan-dev"
    location   = "malaysiawest"
    managed_by = "terraform"
  }

  rg2 = {
    name       = "rg-teju-dev"
    location   = "malaysiawest"
    managed_by = "terraform"
  }

   rg3 = {
    name       = "rg-rahul-dev"
    location   = "malaysiawest"
    managed_by = "terraform"
  }
}

vnets = {
  vnet1 = {
    name                = "vnet-milan-dev"
    resource_group_name = "rg-milan-dev"
    location            = "malaysiawest"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-subnet-dev"
    resource_group_name  = "rg-milan-dev"
    virtual_network_name = "vnet-milan-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }

  subnet2 = {
    name                 = "backend-subnet-dev"
    resource_group_name  = "rg-milan-dev"
    virtual_network_name = "vnet-milan-dev"
    address_prefixes     = ["10.0.2.0/24"]
  }

  subnet3 = {
    name                 = "database-subnet-dev"
    resource_group_name  = "rg-milan-dev"
    virtual_network_name = "vnet-milan-dev"
    address_prefixes     = ["10.0.3.0/24"]
  }

  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-milan-dev"
    virtual_network_name = "vnet-milan-dev"
    address_prefixes     = ["10.0.10.0/26"]
  }

  appgw = {
    name                 = "appgw-subnet-dev"
    resource_group_name  = "rg-milan-dev"
    virtual_network_name = "vnet-milan-dev"
    address_prefixes     = ["10.0.20.0/24"]
  }
}

public_ips = {
  bastion = {
    name                = "pip-bastion-dev"
    resource_group_name = "rg-milan-dev"
    location            = "malaysiawest"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  appgw = {
    name                = "pip-appgw-dev"
    resource_group_name = "rg-milan-dev"
    location            = "malaysiawest"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

bastions = {
  bastion1 = {
    bastion_name        = "bastion-dev"
    resource_group_name = "rg-milan-dev"
    location            = "malaysiawest"

    subnet_name          = "AzureBastionSubnet"
    virtual_network_name = "vnet-milan-dev"
    bastion_pip_name     = "pip-bastion-dev"
  }
}

application_gateways = {

  appgw1 = {

    appgw_name           = "appgw-dev"
    resource_group_name  = "rg-milan-dev"
    location             = "malaysiawest"
    virtual_network_name = "vnet-milan-dev"
    subnet_name          = "appgw-subnet-dev"
    public_ip_name       = "pip-appgw-dev"
    sku_name             = "Standard_v2"
    sku_tier             = "Standard_v2"
    capacity             = 2
    frontend_port        = 80
    backend_pool_name    = "backendpool"
    backend_ip_addresses = ["10.0.2.4"]
    http_setting_name    = "http-setting"
    listener_name        = "listener"
    routing_rule_name    = "rule1"
  }
}

key_vaults = {
  kv1 = {
    name                = "kv-milan-dev-001"
    resource_group_name = "rg-milan-dev"
    location            = "malaysiawest"
    sku_name            = "standard"

    purge_protection_enabled      = false
    soft_delete_retention_days    = 7
    public_network_access_enabled = true

   
  }
}

key_vault_secrets = {

  secret1 = {

    key_vault_name      = "kv-milan-dev-001"
    resource_group_name = "rg-milan-dev"

    secret_name  = "azureusers"
    secret_value = "OKPokpc6S*!@1234"

  }

}



vms = {
  vm1 = {
    nic_name             = "nic-frontend-vm-dev"
    location             = "malaysiawest"
    resource_group_name  = "rg-milan-dev"
    subnet_name          = "frontend-subnet-dev"
    virtual_network_name = "vnet-milan-dev"

    vm_name        = "frontend-vm-dev"
    vm_size        = "Standard_D2s_v3"
    admin_username = "azureusers"
    admin_password = "OKPokpc6S*!@1234"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }

  vm2 = {
    nic_name             = "nic-backend-vm-dev"
    location             = "malaysiawest"
    resource_group_name  = "rg-milan-dev"
    subnet_name          = "backend-subnet-dev"
    virtual_network_name = "vnet-milan-dev"


    vm_name        = "backend-vm-dev"
    vm_size        = "Standard_D2s_v3"
    admin_username = "azureusers"
    admin_password = "OKPokpc6S*!@1234"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }


}


