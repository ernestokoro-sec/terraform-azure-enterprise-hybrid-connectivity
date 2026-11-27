output "id" {
  description = "The resource ID of the Route Table."
  value       = azurerm_route_table.this.id
}

output "name" {
  description = "The name of the Route Table."
  value       = azurerm_route_table.this.name
}

output "subnet_associations" {
  description = "Subnet IDs associated with this Route Table."
  value       = [for association in azurerm_subnet_route_table_association.this : association.subnet_id]
}