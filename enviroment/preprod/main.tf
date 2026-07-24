module "resource_group" {
    source = "../../modules/azurerm_resource_group_name"
    rgs = var.rgs
  
}

module "virtual_network" {
    depends_on = [ module.resource_group ]
    source = "../../modules/azurerm_virtual_network"
    vnets = var.vnets
  
}


module "subnet" {
    depends_on = [ module.resource_group, module.virtual_network ]
    source = "../../modules/azurerm_subnet"
    subnets = var.subnets
  
}

module "public_ip" {
    source = "../../modules/azurerm_public_ip"
    depends_on = [ module.resource_group]
  ips = var.ips
}

module "bastion" {
    depends_on = [ module.resource_group, module.subnet, module.virtual_network ]
    source = "../../modules/azurerm_bastion"
    bastion = var.bastion
  
}
 module "nic" {
    depends_on = [ module.resource_group, module.public_ip, module.subnet ]
    source = "../../modules/azurerm_nic"
    nics = var.nics
   
 }

 module "vms" {
    depends_on = [ module.resource_group, module.nic ]
    source = "../../modules/azurerm_virtual_machine"
    vms = var.vms
    windows = var.windows
 }
