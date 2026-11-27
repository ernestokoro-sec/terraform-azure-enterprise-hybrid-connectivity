variable "name" {
  description = "Name of the Windows virtual machine."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual machine."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "subnet_id" {
  description = "Subnet where the virtual machine will be deployed."
  type        = string
}

variable "vm_size" {
  description = "Azure virtual machine size."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "admin_username" {
  description = "Local administrator username."
  type        = string
}

variable "admin_password" {
  description = "Local administrator password."
  type        = string
  sensitive   = true
}

variable "private_ip_address" {
  description = "Optional static private IP address."
  type        = string
  default     = null
}

variable "os_disk_storage_account_type" {
  description = "Managed OS disk storage type."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "tags" {
  description = "Tags assigned to the virtual machine."
  type        = map(string)
  default     = {}
}