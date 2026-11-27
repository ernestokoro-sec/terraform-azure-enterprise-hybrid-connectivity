# ============================================================
# AZURE RESOURCE MANAGER PROVIDER CONFIGURATION
# ============================================================

provider "azurerm" {
  features {}

  # Specify the target Azure subscription.
  subscription_id = var.subscription_id
}