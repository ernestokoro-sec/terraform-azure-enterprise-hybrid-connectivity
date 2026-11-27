resource "azurerm_virtual_network_gateway_connection" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  type                       = "ExpressRoute"
  virtual_network_gateway_id = var.virtual_network_gateway_id
  express_route_circuit_id   = var.express_route_circuit_id

  routing_weight = var.routing_weight

  tags = var.tags
}