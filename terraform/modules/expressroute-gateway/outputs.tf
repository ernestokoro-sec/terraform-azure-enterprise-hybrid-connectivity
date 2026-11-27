output "id" {
  description = "The resource ID of the ExpressRoute Gateway."
  value       = azurerm_virtual_network_gateway.this.id
}

output "name" {
  description = "The name of the ExpressRoute Gateway."
  value       = azurerm_virtual_network_gateway.this.name
}