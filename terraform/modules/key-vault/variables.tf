variable "name" {
  description = "Name of the Azure Key Vault."
  type        = string
}

variable "location" {
  description = "Azure region for Key Vault."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra ID tenant ID."
  type        = string
}

variable "sku_name" {
  description = "Key Vault pricing tier."
  type        = string
  default     = "standard"
}

variable "enable_rbac_authorization" {
  description = "Enables Azure RBAC-based access control."
  type        = bool
  default     = true
}

variable "purge_protection_enabled" {
  description = "Enables protection against permanent deletion."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Number of days deleted objects are retained."
  type        = number
  default     = 90
}

variable "public_network_access_enabled" {
  description = "Controls public network access to Key Vault."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags assigned to Azure Key Vault."
  type        = map(string)
  default     = {}
}