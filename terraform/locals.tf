# ============================================================
# RESOURCE NAMING AND COMMON TAGS
# ============================================================

locals {
  # Generate a consistent resource naming prefix.
  name_prefix = "${var.environment}-${var.project_name}"

  # Apply standard governance tags across supported resources.
  tags = {
    Environment  = var.environment
    Project      = var.project_name
    ManagedBy    = "Terraform"
    Owner        = "Network and Cloud Security"
    Architecture = "Hybrid Connectivity"
  }
}