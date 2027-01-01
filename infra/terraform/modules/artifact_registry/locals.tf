locals {
  common_labels = {
    app         = var.app_name
    environment = var.environment
    managed_by  = "terraform"
  }
}
