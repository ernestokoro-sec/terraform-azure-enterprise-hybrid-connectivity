output "id" {
  description = "The resource ID of the ExpressRoute circuit."
  value       = azurerm_express_route_circuit.this.id
}

output "name" {
  description = "The name of the ExpressRoute circuit."
  value       = azurerm_express_route_circuit.this.name
}

output "service_key" {
  description = "The service key required by the connectivity provider."
  value       = azurerm_express_route_circuit.this.service_key
  sensitive   = true
}

output "service_provider_provisioning_state" {
  description = "The connectivity provider provisioning status."
  value       = azurerm_express_route_circuit.this.service_provider_provisioning_state
}