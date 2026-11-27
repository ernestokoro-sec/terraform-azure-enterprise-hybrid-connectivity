output "subnet_ids" {
  description = "Map of subnet names and resource IDs"

  value = {
    for name, subnet in azurerm_subnet.this :
    name => subnet.id
  }
}

output "subnet_prefixes" {
  description = "Map of subnet names and address prefixes"

  value = {
    for name, subnet in azurerm_subnet.this :
    name => subnet.address_prefixes
  }
}