variable "name" {
  description = "Name of the ExpressRoute Gateway."
  type        = string
}

variable "location" {
  description = "Azure region for the ExpressRoute Gateway."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "sku" {
  description = "SKU of the ExpressRoute Gateway."
  type        = string
  default     = "ErGw1AZ"
}

variable "gateway_subnet_id" {
  description = "Resource ID of the GatewaySubnet."
  type        = string
}

variable "public_ip_address_id" {
  description = "Resource ID of the ExpressRoute Gateway public IP."
  type        = string
}

variable "tags" {
  description = "Tags assigned to the ExpressRoute Gateway."
  type        = map(string)
  default     = {}
}