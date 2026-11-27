variable "name" {
  description = "Name of the Local Network Gateway."
  type        = string
}

variable "location" {
  description = "Azure region for the Local Network Gateway."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "gateway_address" {
  description = "Public IP address of the on-premises VPN gateway."
  type        = string
}

variable "bgp_asn" {
  description = "BGP autonomous system number of the on-premises gateway."
  type        = number
  default     = 65010
}

variable "bgp_peering_address" {
  description = "Private BGP peering IP address of the on-premises gateway."
  type        = string
}

variable "tags" {
  description = "Tags assigned to the Local Network Gateway."
  type        = map(string)
  default     = {}
}