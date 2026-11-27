output "id" {
  description = "The resource ID of the Azure Firewall Policy."
  value       = azurerm_firewall_policy.this.id
}

output "name" {
  description = "The name of the Azure Firewall Policy."
  value       = azurerm_firewall_policy.this.name
}