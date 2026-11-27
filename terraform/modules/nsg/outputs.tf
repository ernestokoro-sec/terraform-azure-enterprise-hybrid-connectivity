output "id" {
  description = "The resource ID of the Network Security Group."
  value       = azurerm_network_security_group.this.id
}

output "name" {
  description = "The name of the Network Security Group."
  value       = azurerm_network_security_group.this.name
}

output "security_rules" {
  description = "The security rules configured within the NSG."
  value       = azurerm_network_security_group.this.security_rule
}

output "subnet_associations" {
  description = "Subnet IDs associated with this Network Security Group."
  value = [
    for association in azurerm_subnet_network_security_group_association.this :
    association.subnet_id
  ]
}