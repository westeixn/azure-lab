### Virtual Network (VNet)
resource "azurerm_virtual_network" "vnet_lab" {
  name                = "vnet-corporativa"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_cidr
  tags                = var.common_tags
}

### Subnet (VLAN)
resource "azurerm_subnet" "subnet_servers" {
  name                 = "subnet-servidores"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet_lab.name
  address_prefixes     = var.subnet_cidr
}

### Firewall (NSG)
resource "azurerm_network_security_group" "nsg_lab" {
  name                = "nsg-servidores"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.common_tags
}
resource "azurerm_network_security_rule" "nsg_rule" {
  for_each                    = var.nsg_rules
  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg_lab.name
}

### Associacao NSG -> Subnet
resource "azurerm_subnet_network_security_group_association" "associacao_lab" {
  subnet_id                 = azurerm_subnet.subnet_servers.id
  network_security_group_id = azurerm_network_security_group.nsg_lab.id
}
