variable "name" {
  description = "Name of the diagnostic setting."
  type        = string
}

variable "target_resource_id" {
  description = "Resource ID of the Azure resource being monitored."
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Resource ID of the destination Log Analytics workspace."
  type        = string
}

variable "log_categories" {
  description = "Supported resource log categories to enable."
  type        = set(string)
  default     = []
}

variable "metric_categories" {
  description = "Supported resource metric categories to enable."
  type        = set(string)
  default     = []
}

variable "log_analytics_destination_type" {
  description = "Log Analytics destination table type."
  type        = string
  default     = "Dedicated"
}