rgs = {
        rg1 = {
            name = "sona-rg9"
            location = "westus"
        }
    }

    vnets = {
      vnet1 = {
        name = "sona-vnet9"
        resource_group_name = "sona-rg9"
        location = "westus"
        address_space = ["10.0.0.0/16"]
      }
    }

    subnets = {
    subnet1 = {
        name = "AzureBastionSubnet"
        virtual_network_name = "sona-vnet9"
        resource_group_name = "sona-rg9"
        address_prefixes = ["10.0.1.0/26"]
    }
    subnet2 = { 
         name = "forntend-vm"
        virtual_network_name = "sona-vnet9"
        resource_group_name = "sona-rg9"
        address_prefixes = ["10.0.2.0/24"]
        }
    subnet3 = {
          name = "backend-vm"
        virtual_network_name = "sona-vnet9"
        resource_group_name = "sona-rg9"
        address_prefixes = ["10.0.3.0/24"]
    }
}

ips = {
    ip1 ={
        name = "bastion-ip"
        resource_group_name = "sona-rg9"
        location = "westus"
        allocation_method = "Static"
    }
    ip2 = {
         name = "forntend-ip"
        resource_group_name = "sona-rg9"
        location = "westus"
        allocation_method = "Static"
    }
    

    ip3 = {
         name = "backend-ip"
        resource_group_name = "sona-rg9"
        location = "westus"
        allocation_method = "Static"
    }
}
  
bastion = {
        bastion1 = {
            subnet_name = "AzureBastionSubnet"
            name = "bastion"
            location = "westus"
            virtual_network_name = "sona-vnet9"
            resource_group_name = "sona-rg9"
            ip_name = "bastion-ip"
        }
    }
 
 nics =  {
      nic1 = {
        subnet_name = "forntend-vm"
        ip_name = "forntend-ip"
        virtual_network_name = "sona-vnet9"
        name = "forntend-nic"
        location = "westus"
        resource_group_name = "sona-rg9"
      }
      nic2 = {
         subnet_name = "backend-vm"
         ip_name = "backend-ip"
          virtual_network_name = "sona-vnet9"
        name = "backend-nic"
        location = "westus"
        resource_group_name = "sona-rg9"
      } 
    }


vms = {
    vm1 = {
        nic_name = "forntend-nic"
        name = "linux-vm1"
        resource_group_name = "sona-rg9"
        location = "westus"
        size = "Standard_D2s_v3"
          disable_password_authentication = "false"    
        admin_username = "neetubanti"
        admin_password = "Neetubanti@1234" 
        os_disk = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
   source_image_reference = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

    }
    # vm2 = {
    #     nic_name = "backend-nic"
    #     name = "linux-vm2"
    #     resource_group_name = "sona-rg9"
    #     location = "westus"
    #     size = "Standard_D4s_v3"
    #     admin_username = "neetubanti"
    #     admin_password = "Neetubanti@1234"
     
    # }
}

windows = {
      win1 = {
        win_name = "bankend-winvm"
        nic_name = "backend-nic"
        resource_group_name = "sona-rg9"
        location = "westus"
        size = "Standard_D4s_v3"
        admin_password = "Neetubanti@1234"
        admin_username = "neetubanti"
        os_disk = {
     caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
        } 
        
  source_image_reference = {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
      }
}