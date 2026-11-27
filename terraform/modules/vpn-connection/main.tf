resource "azurerm_virtual_network_gateway_connection" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  type                       = "IPsec"
  virtual_network_gateway_id = var.virtual_network_gateway_id
  local_network_gateway_id   = var.local_network_gateway_id

  connection_protocol = "IKEv2"
  connection_mode     = "Default"

  bgp_enabled = true
  shared_key  = var.shared_key

  use_policy_based_traffic_selectors = false

  ipsec_policy {
    dh_group         = "DHGroup14"
    ike_encryption   = "AES256"
    ike_integrity    = "SHA256"
    ipsec_encryption = "AES256"
    ipsec_integrity  = "SHA256"
    pfs_group        = "PFS2048"
    sa_lifetime      = 27000
    sa_datasize      = 102400000
  }

  tags = var.tags
}