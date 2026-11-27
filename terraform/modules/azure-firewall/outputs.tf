output "id" {
  description = "The resource ID of the Azure Firewall."
  value       = azurerm_firewall.this.id
}

output "name" {
  description = "The name of the Azure Firewall."
  value       = azurerm_firewall.this.name
}

output "private_ip_address" {
  description = "The private IP address assigned to Azure Firewall."
  value       = azurerm_firewall.this.ip_configuration[0].private_ip_address
}

output "public_ip_address_id" {
  description = "The resource ID of the public IP associated with Azure Firewall."
  value       = azurerm_firewall.this.ip_configuration[0].public_ip_address_id
}