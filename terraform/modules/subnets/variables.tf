variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "virtual_network_name" {
  description = "Parent virtual network name"
  type        = string
}

variable "subnets" {
  description = "Map of subnet names and address prefixes"
  type        = map(list(string))
}

variable "private_endpoint_network_policies" {
  description = "Private endpoint network policies by subnet name"
  type        = map(string)
  default     = {}
}