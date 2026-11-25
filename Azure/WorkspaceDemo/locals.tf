locals {
  env         = terraform.workspace
  name_prefix = "${var.project}-${local.env}"
  tag = {
    environment = local.env
    project     = var.project
    managed_by  = "Terraform"
  }
}