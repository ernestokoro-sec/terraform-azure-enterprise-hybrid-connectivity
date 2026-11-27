resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.virtual_network_name
  address_prefixes     = each.value

  # Configure private endpoint network policies per subnet.
  private_endpoint_network_policies = lookup(
    var.private_endpoint_network_policies,
    each.key,
    "Disabled"
  )
}