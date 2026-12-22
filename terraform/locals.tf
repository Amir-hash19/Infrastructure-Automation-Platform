
locals {
  common_labels = {
    project     = var.project_name
    environment = var.environments
    managed_by  = "terraform"
  }
}
