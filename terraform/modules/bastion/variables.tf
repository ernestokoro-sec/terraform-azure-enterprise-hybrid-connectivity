variable "name" {
  description = "Name of the Azure Bastion host."
  type        = string
}

variable "location" {
  description = "Azure region for Azure Bastion."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of the AzureBastionSubnet."
  type        = string
}

variable "public_ip_address_id" {
  description = "Resource ID of the Azure Bastion public IP."
  type        = string
}

variable "sku" {
  description = "Azure Bastion SKU."
  type        = string
  default     = "Standard"
}

variable "copy_paste_enabled" {
  description = "Enables copy and paste functionality."
  type        = bool
  default     = true
}

variable "file_copy_enabled" {
  description = "Enables file transfer functionality."
  type        = bool
  default     = false
}

variable "ip_connect_enabled" {
  description = "Enables connection using private IP addresses."
  type        = bool
  default     = true
}

variable "tunneling_enabled" {
  description = "Enables native client tunneling."
  type        = bool
  default     = true
}

variable "scale_units" {
  description = "Number of Azure Bastion scale units."
  type        = number
  default     = 2
}

variable "tags" {
  description = "Tags assigned to Azure Bastion."
  type        = map(string)
  default     = {}
}