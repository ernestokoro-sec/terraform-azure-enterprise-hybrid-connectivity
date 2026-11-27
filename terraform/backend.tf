# ============================================================
# AZURE STORAGE REMOTE STATE BACKEND
# ============================================================

terraform {
  backend "azurerm" {
    # Authenticate to Azure Storage using Microsoft Entra ID.
    use_azuread_auth = true
  }
}