variable "name" {
  description = "Name of the Network Security Group."
  type        = string
}

variable "location" {
  description = "Azure region for the NSG."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "security_rules" {
  description = "Security rules configured within the NSG."

  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = optional(string, "*")
    destination_port_range     = optional(string, "*")
    source_address_prefix      = optional(string, "*")
    destination_address_prefix = optional(string, "*")
  }))

  default = []
}

variable "tags" {
  description = "Tags assigned to the NSG."
  type        = map(string)
  default     = {}
}

variable "subnet_ids" {
  description = "Map of subnet names and resource IDs associated with the NSG."
  type        = map(string)
  default     = {}
}