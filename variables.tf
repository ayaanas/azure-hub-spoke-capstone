variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "environment" {
  type = string

  validation {
    condition = contains(
      ["dev", "test", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, test or prod."
  }
}

variable "owner" {
  type = string
}

variable "costcentre" {
  type = string
}

variable "hub_address_space" {
  type = string
}

variable "hub_subnets" {
  type = map(string)
}

variable "spokes" {
  type = map(object({
    address_space = string
    subnet_cidr   = string
    private_ip    = string
    vm_size       = string
  }))

  validation {
    condition = alltrue([
      for s in values(var.spokes) :
      can(cidrnetmask(s.address_space)) &&
      can(cidrnetmask(s.subnet_cidr))
    ])
    error_message = "Spoke networks must use valid IPv4 CIDRs."
  }
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_public_key" {
  type = string
}
