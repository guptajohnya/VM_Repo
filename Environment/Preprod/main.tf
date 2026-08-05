module "resource_group" {
    source = "../../Module/Resource_Group"
    rgs = var.rgs
}

module "virtual_network" {
    depends_on = [ module.resource_group ]
  source = "../../Module/Virtual_Network"
  vnets = var.vnets
}
module "subnet" {
    depends_on = [ module.virtual_network ]
    source = "../../Module/Subnet"
    subnets = var.subnets
}
module "public_ip" {
    depends_on = [ module.resource_group ]
    source = "../../module/Public_ip"
    pips = var.pips
}
module "nic" {
    depends_on = [ module.subnet, module.public_ip ]
    source = "../../Module/NIC"
    vms = var.vms
}