output "vnet_id" {
  value = azurerm_virtual_network.spoke.id
}

output "vnet_name" {
  value = azurerm_virtual_network.spoke.name
}

output "subnet_id" {
  value = azurerm_subnet.workload.id
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "private_ip" {
  value = azurerm_network_interface.vm.private_ip_address
}

output "nic_id" {
  value = azurerm_network_interface.vm.id
}

output "route_table_id" {
  value = azurerm_route_table.spoke.id
}
