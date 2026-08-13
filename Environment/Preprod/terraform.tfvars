rgs ={
  rg1 = {
    name     = "rg_preprod"
    location = "eastus2"

    rg2 = {
      name     = "rg_preprod1"
      location = "eastus2"
    }
    
    rg3 = {
      name     = "rg_preprod2"
      location = "eastus2"
    }
        rg4 = {
      name     = "rg_preprod4"
      location = "eastus2"
    }
  }
}  
vnets = {
  vnet1 = {
    name                = "vnet_preprod"
    location            = "eastus2"
    resource_group_name = "rg_preprod"
    address_space       = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet1 = {
    name                 = "frontend_subnet"
    resource_group_name  = "rg_preprod"
    virtual_network_name = "vnet_preprod"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "backend_subnet"
    resource_group_name  = "rg_preprod"
    virtual_network_name = "vnet_preprod"
    address_prefixes     = ["10.0.2.0/24"]
  }
    subnet3 = {
    name                 = "database_subnet"
    resource_group_name  = "rg_preprod"
    virtual_network_name = "vnet_preprod"
    address_prefixes     = ["10.0.3.0/24"]
  }
}
pips = {
  pip1 = {
    name                = "frontend_pip"
    resource_group_name = "rg_preprod"
    location            = "eastus2"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "backend_pip"
    resource_group_name = "rg_preprod"
    location            = "eastus2"
    allocation_method   = "Static"
  }
  }  
  vms = {
  vm1 = {
    subnet_name                   = "frontend_subnet"
    vnet_name                     = "vnet_preprod"
    rg_name                       = "rg_preprod"
    pip_name                      = "frontend_pip"
    nic_name                      = "frontend_nic"
    location                      = "eastus2"
    ip_config_name                = "config_dev"
    private_ip_address_allocation = "Dynamic"
    vm_name                       = "frontendvm"
    vm_size                       = "Standard_D2s_v3"
    username                      = "devopsadmin"
    password                      = "Jio@2026#DevOps"
    image_publisher               = "Canonical"
    image_offer                   = "0001-com-ubuntu-server-jammy"
    image_sku                     = "22_04-lts"
    image_version                 = "latest"
  }
  vm2 = {
    subnet_name                   = "backend_subnet"
    vnet_name                     = "vnet_preprod"
    rg_name                       = "rg_preprod"
    pip_name                      = "backend_pip"
    nic_name                      = "backend_nic"
    location                      = "eastus2"
    ip_config_name                = "config_dev1"
    private_ip_address_allocation = "Dynamic"
    vm_name                       = "backendvm"
    vm_size                       = "Standard_D2s_v3"
    username                      = "devopsadmin"
    password                      = "Jio@2026#DevOps"
    image_publisher               = "Canonical"
    image_offer                   = "0001-com-ubuntu-server-jammy"
    image_sku                     = "22_04-lts"
    image_version                 = "latest"
  }
}  