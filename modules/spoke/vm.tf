resource "azurerm_network_interface" "vm" {
  name                = "nic-${var.name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.workload.id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.private_ip
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                              = "vm-${var.name}"
  resource_group_name               = var.resource_group_name
  location                          = var.location
  size                              = var.vm_size
  admin_username                    = var.admin_username
  disable_password_authentication   = true
  provision_vm_agent                = true
  vm_agent_platform_updates_enabled = true
  network_interface_ids             = [azurerm_network_interface.vm.id]
  tags                              = var.tags

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    name                 = "osdisk-${var.name}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  depends_on = [
    azurerm_subnet_network_security_group_association.workload,
    azurerm_subnet_route_table_association.workload
  ]
}
