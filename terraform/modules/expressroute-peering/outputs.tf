output "id" {
  description = "The resource ID of the ExpressRoute private peering."
  value       = azurerm_express_route_circuit_peering.this.id
}

output "primary_peer_address_prefix" {
  description = "The primary ExpressRoute BGP peering subnet."
  value       = azurerm_express_route_circuit_peering.this.primary_peer_address_prefix
}

output "secondary_peer_address_prefix" {
  description = "The secondary ExpressRoute BGP peering subnet."
  value       = azurerm_express_route_circuit_peering.this.secondary_peer_address_prefix
}