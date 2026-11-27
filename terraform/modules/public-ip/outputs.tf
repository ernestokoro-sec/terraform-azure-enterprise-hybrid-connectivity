output "id" {
  description = "Public IP resource ID"
  value       = azurerm_public_ip.this.id
}

output "ip_address" {
  description = "Allocated public IP address"
  value       = azurerm_public_ip.this.ip_address
}

output "name" {
  description = "Public IP resource name"
  value       = azurerm_public_ip.this.name
}