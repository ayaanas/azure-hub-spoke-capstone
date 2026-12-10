locals {
  tags = {
    owner       = var.owner
    environment = var.environment
    managed_by  = "terraform"
    costcentre  = var.costcentre
  }
}

module "hub" {
  source = "./modules/hub"

  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = var.hub_address_space
  subnets             = var.hub_subnets

  spoke1_cidr = var.spokes["spoke1"].subnet_cidr
  spoke2_cidr = var.spokes["spoke2"].subnet_cidr

  tags = local.tags
}

module "spoke" {
  source   = "./modules/spoke"
  for_each = var.spokes

  name                = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = each.value.address_space
  subnet_cidr         = each.value.subnet_cidr
  private_ip          = each.value.private_ip
  vm_size             = each.value.vm_size
  admin_username      = var.admin_username
  ssh_public_key      = var.ssh_public_key
  firewall_private_ip = module.hub.firewall_private_ip

  remote_spoke_cidrs = {
    for name, spoke in var.spokes :
    name => spoke.address_space
    if name != each.key
  }

  remote_workload_cidrs = [
    for name, spoke in var.spokes :
    spoke.subnet_cidr
    if name != each.key
  ]

  tags = local.tags
}
