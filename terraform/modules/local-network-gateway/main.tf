resource "azurerm_local_network_gateway" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  gateway_address = var.gateway_address

  bgp_settings {
    asn                 = var.bgp_asn
    bgp_peering_address = var.bgp_peering_address
    peer_weight         = 0
  }

  tags = var.tags
}