resource "azurerm_route_table" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  # Control the propagation of BGP-learned routes.
  bgp_route_propagation_enabled = var.bgp_route_propagation_enabled

  # Create custom routes from the supplied route definitions.
  dynamic "route" {
    for_each = var.routes

    content {
      name                   = route.value.name
      address_prefix         = route.value.address_prefix
      next_hop_type          = route.value.next_hop_type
      next_hop_in_ip_address = route.value.next_hop_in_ip_address
    }
  }

  tags = var.tags
}

# Associate the Route Table with the specified subnets.
resource "azurerm_subnet_route_table_association" "this" {
  for_each = var.subnet_ids

  subnet_id      = each.value
  route_table_id = azurerm_route_table.this.id
}