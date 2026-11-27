output "id" {
  description = "The resource ID of Azure Bastion."
  value       = azurerm_bastion_host.this.id
}

output "name" {
  description = "The name of Azure Bastion."
  value       = azurerm_bastion_host.this.name
}

output "dns_name" {
  description = "The DNS name of Azure Bastion."
  value       = azurerm_bastion_host.this.dns_name
}