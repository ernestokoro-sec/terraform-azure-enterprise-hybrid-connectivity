output "id" {
  description = "The resource ID of the diagnostic setting."
  value       = azurerm_monitor_diagnostic_setting.this.id
}

output "name" {
  description = "The name of the diagnostic setting."
  value       = azurerm_monitor_diagnostic_setting.this.name
}

output "target_resource_id" {
  description = "The resource ID of the monitored Azure resource."
  value       = azurerm_monitor_diagnostic_setting.this.target_resource_id
}

output "log_analytics_workspace_id" {
  description = "The resource ID of the destination Log Analytics workspace."
  value       = azurerm_monitor_diagnostic_setting.this.log_analytics_workspace_id
}