variable "name" {
  description = "Name of the Azure Route Table."
  type        = string
}

variable "location" {
  description = "Azure region for the Route Table."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "bgp_route_propagation_enabled" {
  description = "Controls whether BGP-learned routes are propagated."
  type        = bool
  default     = true
}

variable "routes" {
  description = "Custom routes configured in the Route Table."

  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))

  default = []
}

variable "subnet_ids" {
  description = "Map of subnet names and resource IDs associated with the Route Table."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags assigned to the Route Table."
  type        = map(string)
  default     = {}
}