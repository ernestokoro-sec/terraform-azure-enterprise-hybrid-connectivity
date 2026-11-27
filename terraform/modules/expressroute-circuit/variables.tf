variable "name" {
  description = "Name of the ExpressRoute circuit."
  type        = string
}

variable "location" {
  description = "Azure region for the ExpressRoute circuit resource."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "service_provider_name" {
  description = "ExpressRoute connectivity service provider."
  type        = string
}

variable "peering_location" {
  description = "Physical ExpressRoute peering location."
  type        = string
}

variable "bandwidth_in_mbps" {
  description = "ExpressRoute circuit bandwidth in Mbps."
  type        = number
  default     = 1000
}

variable "sku_tier" {
  description = "ExpressRoute circuit SKU tier."
  type        = string
  default     = "Standard"
}

variable "sku_family" {
  description = "ExpressRoute circuit billing model."
  type        = string
  default     = "MeteredData"
}

variable "tags" {
  description = "Tags assigned to the ExpressRoute circuit."
  type        = map(string)
  default     = {}
}