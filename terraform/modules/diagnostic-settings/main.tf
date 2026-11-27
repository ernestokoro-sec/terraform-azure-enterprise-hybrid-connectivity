resource "azurerm_monitor_diagnostic_setting" "this" {
  name                       = var.name
  target_resource_id         = var.target_resource_id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  log_analytics_destination_type = var.log_analytics_destination_type

  # Enable the specified resource log categories.
  dynamic "enabled_log" {
    for_each = var.log_categories

    content {
      category = enabled_log.value
    }
  }

  # Enable the specified resource metric categories.
  dynamic "enabled_metric" {
    for_each = var.metric_categories

    content {
      category = enabled_metric.value
    }
  }
}