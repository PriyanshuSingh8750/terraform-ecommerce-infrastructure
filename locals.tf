locals {
  bucket_name = "${var.project_name}-${var.environment}-product-assets-priyanshu-v2"

  storage_requirements = {
    assets = "product-assets"
    logs   = "application-logs"
    backup = "backup"
  }

  # Conditional value driven by environment
  versioning_enabled = var.environment == "prod" ? true : false

  # Example `for` expression transforming the map into a list of names
  storage_bucket_names = [
    for key, purpose in local.storage_requirements :
    "${var.project_name}-${var.environment}-${purpose}-priyanshu-${key}"
  ]
}