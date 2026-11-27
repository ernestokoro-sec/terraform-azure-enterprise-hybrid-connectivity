variable "name" {
  description = "Name of the site-to-site VPN connection."
  type        = string
}

variable "location" {
  description = "Azure region for the VPN connection."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "virtual_network_gateway_id" {
  description = "Resource ID of the Azure VPN Gateway."
  type        = string
}

variable "local_network_gateway_id" {
  description = "Resource ID of the remote Local Network Gateway."
  type        = string
}

variable "shared_key" {
  description = "Pre-shared key for IPsec VPN authentication."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags assigned to the VPN connection."
  type        = map(string)
  default     = {}
}