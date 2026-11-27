output "id" {
  description = "The resource ID of the Azure Key Vault."
  value       = azurerm_key_vault.this.id
}

output "name" {
  description = "The name of the Azure Key Vault."
  value       = azurerm_key_vault.this.name
}

output "vault_uri" {
  description = "The URI used to access the Azure Key Vault."
  value       = azurerm_key_vault.this.vault_uri
}