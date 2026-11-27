variable "name" {
  description = "VPN Gateway name"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "sku" {
  description = "Azure VPN Gateway SKU"
  type        = string
  default     = "VpnGw1AZ"
}

variable "gateway_subnet_id" {
  description = "Shared GatewaySubnet resource ID"
  type        = string
}

variable "public_ip_address_id_1" {
  description = "Public IP resource ID for VPN instance 1"
  type        = string
}

variable "public_ip_address_id_2" {
  description = "Public IP resource ID for VPN instance 2"
  type        = string
}

variable "bgp_asn" {
  description = "Azure VPN Gateway BGP ASN"
  type        = number
  default     = 65515
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}