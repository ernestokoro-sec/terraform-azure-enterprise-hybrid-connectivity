resource "azurerm_virtual_network_gateway" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  type          = "Vpn"
  vpn_type      = "RouteBased"
  sku           = var.sku
  active_active = true
  bgp_enabled   = true

  ip_configuration {
    name                          = "vpn-ipconfig-01"
    public_ip_address_id          = var.public_ip_address_id_1
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }

  ip_configuration {
    name                          = "vpn-ipconfig-02"
    public_ip_address_id          = var.public_ip_address_id_2
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }

  bgp_settings {
    asn = var.bgp_asn
  }

  tags = var.tags
}