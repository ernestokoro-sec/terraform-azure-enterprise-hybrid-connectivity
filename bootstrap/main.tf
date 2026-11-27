# ============================================================
# 01. TERRAFORM AND PROVIDER CONFIGURATION
# ============================================================

terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.42.0, < 5.0.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id     = var.subscription_id
  storage_use_azuread = true
}


# ============================================================
# 02. CURRENT AZURE IDENTITY
# ============================================================

data "azurerm_client_config" "current" {}


# ============================================================
# 03. LOCAL VALUES
# ============================================================

locals {
  name_prefix = "${var.environment}-${var.project_name}"

  # Generate a deterministic storage account name.
  storage_account_name = "st${var.environment}${var.project_name}${substr(md5(var.subscription_id), 0, 8)}"

  tags = {
    Environment  = var.environment
    Project      = var.project_name
    ManagedBy    = "Terraform"
    Owner        = "Network and Cloud Security"
    Architecture = "Hybrid Connectivity"
    Purpose      = "Terraform Remote State"
  }
}


# ============================================================
# 04. REMOTE STATE RESOURCE GROUP
# ============================================================

resource "azurerm_resource_group" "tfstate" {
  name     = "${local.name_prefix}-tfstate-rg"
  location = var.location

  tags = local.tags
}


# ============================================================
# 05. REMOTE STATE STORAGE ACCOUNT
# ============================================================

resource "azurerm_storage_account" "tfstate" {
  name                     = local.storage_account_name
  resource_group_name      = azurerm_resource_group.tfstate.name
  location                 = azurerm_resource_group.tfstate.location
  account_kind             = "StorageV2"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Enforce secure storage access.
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  default_to_oauth_authentication = true
  public_network_access_enabled   = true

  # Protect Terraform state against accidental deletion.
  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 30
    }

    container_delete_retention_policy {
      days = 30
    }
  }

  # Protect the state storage account from Terraform destruction.
  lifecycle {
    prevent_destroy = true
  }

  tags = local.tags
}


# ============================================================
# 06. STORAGE DATA-PLANE RBAC
# ============================================================

resource "azurerm_role_assignment" "bootstrap_identity" {
  scope                = azurerm_storage_account.tfstate.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}


# ============================================================
# 07. PRIVATE TERRAFORM STATE CONTAINER
# ============================================================

resource "azurerm_storage_container" "tfstate" {
  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.tfstate.id
  container_access_type = "private"

  depends_on = [
    azurerm_role_assignment.bootstrap_identity
  ]

  lifecycle {
    prevent_destroy = true
  }
}


# ============================================================
# 08. RESOURCE DELETION PROTECTION
# ============================================================

resource "azurerm_management_lock" "tfstate" {
  name       = "${local.name_prefix}-tfstate-lock"
  scope      = azurerm_storage_account.tfstate.id
  lock_level = "CanNotDelete"

  notes = "Protects the Terraform remote state storage account from accidental deletion."
}