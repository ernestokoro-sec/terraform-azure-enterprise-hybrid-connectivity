# ============================================================
# BOOTSTRAP INPUT VARIABLES
# ============================================================

variable "subscription_id" {
  description = "Azure subscription ID for the Terraform remote state infrastructure."
  type        = string
}

variable "project_name" {
  description = "Name of the enterprise hybrid connectivity project."
  type        = string
  default     = "hybrid"
}

variable "environment" {
  description = "Infrastructure deployment environment."
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region for the remote state infrastructure."
  type        = string
  default     = "uksouth"
}

variable "container_name" {
  description = "Name of the private blob container storing Terraform state."
  type        = string
  default     = "tfstate"
}