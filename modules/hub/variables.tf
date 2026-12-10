variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "address_space" {
  type = string
}

variable "subnets" {
  type = map(string)
}

variable "spoke1_cidr" {
  type = string
}

variable "spoke2_cidr" {
  type = string
}

variable "tags" {
  type = map(string)
}
