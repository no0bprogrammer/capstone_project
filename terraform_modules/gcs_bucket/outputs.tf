output "bucket_name" {
  description = "Name of the provisioned GCS bucket."
  value       = google_storage_bucket.this.name
}

output "bucket_url" {
  description = "gs:// URI of the bucket."
  value       = google_storage_bucket.this.url
}

output "self_link" {
  description = "Self link of the created GCS bucket."
  value       = google_storage_bucket.this.self_link
}
