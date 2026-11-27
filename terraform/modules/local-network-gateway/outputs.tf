output "id" {
  description = "The ID of the Local Network Gateway."
  value       = azurerm_local_network_gateway.this.id
}

output "name" {
  description = "The name of the Local Network Gateway."
  value       = azurerm_local_network_gateway.this.name
}

output "gateway_address" {
  description = "The remote on-premises VPN gateway public IP address."
  value       = azurerm_local_network_gateway.this.gateway_address
}

output "bgp_settings" {
  description = "The BGP configuration of the on-premises gateway."
  value       = azurerm_local_network_gateway.this.bgp_settings
}