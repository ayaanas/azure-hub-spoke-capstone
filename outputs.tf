output "hub_vnet_id" {
  value = module.hub.vnet_id
}

output "firewall_private_ip" {
  value = module.hub.firewall_private_ip
}

output "firewall_public_ip" {
  value = module.hub.firewall_public_ip
}

output "spoke_vnet_ids" {
  value = {
    for name, spoke in module.spoke :
    name => spoke.vnet_id
  }
}

output "vm_private_ips" {
  value = {
    for name, spoke in module.spoke :
    name => spoke.private_ip
  }
}

output "vm_names" {
  value = {
    for name, spoke in module.spoke :
    name => spoke.vm_name
  }
}

output "workspace_id" {
  value = module.hub.workspace_id
}
