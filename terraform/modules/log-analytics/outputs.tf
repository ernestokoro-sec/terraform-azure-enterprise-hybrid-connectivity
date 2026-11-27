output "id" {
  description = "The resource ID of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "name" {
  description = "The name of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.this.name
}

output "workspace_id" {
  description = "The unique workspace ID of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.this.workspace_id
}