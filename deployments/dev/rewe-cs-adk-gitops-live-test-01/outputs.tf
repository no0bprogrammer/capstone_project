output "bucket_name" {
  description = "Name of the provisioned GCS bucket."
  value       = module.rewe_cs_adk_gitops_live_test_01.bucket_name
}

output "bucket_url" {
  description = "gs:// URI of the bucket."
  value       = module.rewe_cs_adk_gitops_live_test_01.bucket_url
}

output "self_link" {
  description = "Self link of the created GCS bucket."
  value       = module.rewe_cs_adk_gitops_live_test_01.self_link
}
