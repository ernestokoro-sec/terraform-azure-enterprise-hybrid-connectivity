variable "name" {
  description = "Name of the Log Analytics workspace."
  type        = string
}

variable "location" {
  description = "Azure region for the Log Analytics workspace."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "sku" {
  description = "Pricing tier of the Log Analytics workspace."
  type        = string
  default     = "PerGB2018"
}

variable "retention_in_days" {
  description = "Number of days logs are retained."
  type        = number
  default     = 90
}

variable "local_authentication_disabled" {
  description = "Disables local authentication using workspace shared keys."
  type        = bool
  default     = true
}

variable "internet_ingestion_enabled" {
  description = "Allows log ingestion through public endpoints."
  type        = bool
  default     = true
}

variable "internet_query_enabled" {
  description = "Allows authorised log queries through public endpoints."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags assigned to the Log Analytics workspace."
  type        = map(string)
  default     = {}
}