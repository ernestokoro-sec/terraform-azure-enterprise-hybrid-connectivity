variable "express_route_circuit_name" {
  description = "Name of the ExpressRoute circuit."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "peer_asn" {
  description = "BGP ASN of the on-premises ExpressRoute router."
  type        = number
  default     = 65010
}

variable "primary_peer_address_prefix" {
  description = "Primary ExpressRoute BGP peering subnet."
  type        = string
}

variable "secondary_peer_address_prefix" {
  description = "Secondary ExpressRoute BGP peering subnet."
  type        = string
}

variable "vlan_id" {
  description = "VLAN ID used for ExpressRoute private peering."
  type        = number
}