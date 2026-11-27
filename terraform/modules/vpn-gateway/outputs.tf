output "id" {
  description = "VPN Gateway resource ID"
  value       = azurerm_virtual_network_gateway.this.id
}

output "name" {
  description = "VPN Gateway name"
  value       = azurerm_virtual_network_gateway.this.name
}

output "bgp_settings" {
  description = "Azure VPN Gateway BGP configuration and peering addresses"
  value       = azurerm_virtual_network_gateway.this.bgp_settings
}