module "rewe_cs_adk_gitops_live_test_01" {
  source = "../../../terraform_modules/gcs_bucket"

  project_id                  = var.project_id
  bucket_name                 = var.bucket_name
  location                    = var.location
  storage_class               = var.storage_class
  enable_versioning           = var.enable_versioning
  uniform_bucket_level_access = var.uniform_bucket_level_access
  lifecycle_age_days          = var.lifecycle_age_days
  force_destroy               = var.force_destroy
  labels                      = var.labels
}
