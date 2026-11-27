output "id" {
  description = "The resource ID of the Windows virtual machine."
  value       = azurerm_windows_virtual_machine.this.id
}

output "name" {
  description = "The name of the Windows virtual machine."
  value       = azurerm_windows_virtual_machine.this.name
}

output "private_ip_address" {
  description = "The private IP address of the virtual machine."
  value       = azurerm_network_interface.this.private_ip_address
}

output "network_interface_id" {
  description = "The resource ID of the virtual machine network interface."
  value       = azurerm_network_interface.this.id
}

output "principal_id" {
  description = "Principal ID of the VM managed identity."
  value       = azurerm_windows_virtual_machine.this.identity[0].principal_id
}