variable "name" {
  description = "Name of the Azure Firewall Policy."
  type        = string
}

variable "location" {
  description = "Azure region for the Firewall Policy."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "sku" {
  description = "Firewall Policy SKU tier."
  type        = string
  default     = "Standard"
}

variable "threat_intelligence_mode" {
  description = "Threat intelligence operating mode."
  type        = string
  default     = "Alert"
}

variable "tags" {
  description = "Tags assigned to the Firewall Policy."
  type        = map(string)
  default     = {}
}

variable "network_rule_collections" {
  description = "Network rule collections associated with the Firewall Policy."

  type = list(object({
    name     = string
    priority = number
    action   = string

    rules = list(object({
      name                  = string
      protocols             = list(string)
      source_addresses      = list(string)
      destination_addresses = list(string)
      destination_ports     = list(string)
    }))
  }))

  default = []
}