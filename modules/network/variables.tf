variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "vnet_cidr" {
  type = list(string)
}

variable "subnet_cidr" {
  type = list(string)
}
variable "allowed_ssh_ip" {
  description = "Public IP address allowed for SSH access"
  type        = string
}
variable "common_tags" {
  description = "Tags for the resources"
  type        = map(string)
}
variable "nsg_rules" {
  description = "Firewall rules"
  type = map(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}