locals {
  common_tags = {
    environment = "dev"
    project     = "azure-lab"
    managed_by  = "terraform"
  }
  nsg_rules = {
    allow_ssh = {
      name                       = each.key
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = var.allowed_ssh_ip
      destination_address_prefix = "*"
    }
    allow_http = {
      name                       = each.key
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}