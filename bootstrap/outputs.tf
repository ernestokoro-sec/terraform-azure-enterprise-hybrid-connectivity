# ============================================================
# 01. REMOTE STATE RESOURCE GROUP
# ============================================================

output "resource_group_name" {
  description = "Name of the Terraform remote state resource group."
  value       = azurerm_resource_group.tfstate.name
}

output "resource_group_id" {
  description = "Resource ID of the remote state resource group."
  value       = azurerm_resource_group.tfstate.id
}


# ============================================================
# 02. REMOTE STATE STORAGE ACCOUNT
# ============================================================

output "storage_account_name" {
  description = "Name of the Terraform remote state storage account."
  value       = azurerm_storage_account.tfstate.name
}

output "storage_account_id" {
  description = "Resource ID of the remote state storage account."
  value       = azurerm_storage_account.tfstate.id
}

output "storage_account_blob_endpoint" {
  description = "Primary blob endpoint of the remote state storage account."
  value       = azurerm_storage_account.tfstate.primary_blob_endpoint
}


# ============================================================
# 03. TERRAFORM STATE CONTAINER
# ============================================================

output "container_name" {
  description = "Name of the private Terraform state blob container."
  value       = azurerm_storage_container.tfstate.name
}


# ============================================================
# 04. STORAGE RBAC AND DELETION PROTECTION
# ============================================================

output "storage_role_assignment_id" {
  description = "Resource ID of the bootstrap identity storage role assignment."
  value       = azurerm_role_assignment.bootstrap_identity.id
}

output "storage_management_lock_id" {
  description = "Resource ID of the storage account deletion protection lock."
  value       = azurerm_management_lock.tfstate.id
}


# ============================================================
# 05. MAIN TERRAFORM BACKEND CONFIGURATION
# ============================================================

output "backend_configuration" {
  description = "Configuration parameters for the main Terraform remote backend."

  value = {
    resource_group_name  = azurerm_resource_group.tfstate.name
    storage_account_name = azurerm_storage_account.tfstate.name
    container_name       = azurerm_storage_container.tfstate.name
    key                  = "${var.environment}/${var.project_name}.tfstate"
    use_azuread_auth     = true
  }
}