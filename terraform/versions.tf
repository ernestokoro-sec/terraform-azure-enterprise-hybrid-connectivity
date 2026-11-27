# ============================================================
# TERRAFORM AND PROVIDER VERSION REQUIREMENTS
# ============================================================

terraform {
  # Support Terraform 1.9 and subsequent 1.x releases.
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    # Use AzureRM version 4.42 or later within the 4.x series.
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.42.0, < 5.0.0"
    }
  }
}