variable "name" {
  description = "Name of the Azure Firewall."
  type        = string
}

variable "location" {
  description = "Azure region for the firewall."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "sku_name" {
  description = "Azure Firewall deployment type."
  type        = string
  default     = "AZFW_VNet"
}

variable "sku_tier" {
  description = "Azure Firewall SKU tier."
  type        = string
  default     = "Standard"
}

variable "subnet_id" {
  description = "Resource ID of the AzureFirewallSubnet."
  type        = string
}

variable "public_ip_address_id" {
  description = "Resource ID of the Azure Firewall public IP."
  type        = string
}

variable "firewall_policy_id" {
  description = "Resource ID of the associated Azure Firewall Policy."
  type        = string
}

variable "zones" {
  description = "Availability zones for Azure Firewall."
  type        = list(string)
  default     = ["1", "2", "3"]
}

variable "tags" {
  description = "Tags assigned to the Azure Firewall."
  type        = map(string)
  default     = {}
}