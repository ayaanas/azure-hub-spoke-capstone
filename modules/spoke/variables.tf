variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "address_space" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "remote_spoke_cidrs" {
  type = map(string)
}

variable "remote_workload_cidrs" {
  type = list(string)
}

variable "firewall_private_ip" {
  type = string
}

variable "private_ip" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "tags" {
  type = map(string)
}
