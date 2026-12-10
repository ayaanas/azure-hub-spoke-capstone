resource "azurerm_public_ip" "firewall" {
  name                = "pip-firewall"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_public_ip" "management" {
  name                = "pip-firewall-management"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_firewall_policy" "hub" {
  name                = "afwp-hub"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Basic"
  tags                = var.tags
}

resource "azurerm_firewall" "hub" {
  name                = "afw-hub"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "AZFW_VNet"
  sku_tier            = "Basic"
  firewall_policy_id  = azurerm_firewall_policy.hub.id
  tags                = var.tags

  ip_configuration {
    name                 = "firewall-ip-config"
    subnet_id            = azurerm_subnet.firewall.id
    public_ip_address_id = azurerm_public_ip.firewall.id
  }

  management_ip_configuration {
    name                 = "management-ip-config"
    subnet_id            = azurerm_subnet.management.id
    public_ip_address_id = azurerm_public_ip.management.id
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_firewall_policy_rule_collection_group" "icmp" {
  name               = "rcg-interspoke"
  firewall_policy_id = azurerm_firewall_policy.hub.id
  priority           = 100

  network_rule_collection {
    name     = "deny-spoke2-to-spoke1"
    priority = 100
    action   = "Deny"

    rule {
      name                  = "deny-reverse-icmp"
      protocols             = ["ICMP"]
      source_addresses      = [var.spoke2_cidr]
      destination_addresses = [var.spoke1_cidr]
      destination_ports     = ["*"]
    }
  }

  network_rule_collection {
    name     = "allow-spoke1-to-spoke2"
    priority = 200
    action   = "Allow"

    rule {
      name                  = "allow-forward-icmp"
      protocols             = ["ICMP"]
      source_addresses      = [var.spoke1_cidr]
      destination_addresses = [var.spoke2_cidr]
      destination_ports     = ["*"]
    }
  }
}
