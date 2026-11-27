variable "name" {
  description = "Name of the ExpressRoute connection."
  type        = string
}

variable "location" {
  description = "Azure region for the ExpressRoute connection."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "virtual_network_gateway_id" {
  description = "Resource ID of the ExpressRoute Gateway."
  type        = string
}

variable "express_route_circuit_id" {
  description = "Resource ID of the ExpressRoute circuit."
  type        = string
}

variable "routing_weight" {
  description = "Routing weight of the ExpressRoute connection."
  type        = number
  default     = 0
}

variable "tags" {
  description = "Tags assigned to the ExpressRoute connection."
  type        = map(string)
  default     = {}
}