variable "project_id" {
  description = "The GCP Project ID where the bucket will be created."
  type        = string
}

variable "bucket_name" {
  description = "Globally unique name for the Cloud Storage bucket (lowercase letters, numbers, hyphens)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9_.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "Bucket name must be 3-63 characters, lowercase alphanumeric, hyphens, underscores, or dots."
  }
}

variable "location" {
  description = "GCP region or multi-region for the bucket (e.g., US, EU, us-central1, asia-south1)."
  type        = string
}

variable "storage_class" {
  description = "Storage class of the bucket (STANDARD, NEARLINE, COLDLINE, ARCHIVE)."
  type        = string
  default     = "STANDARD"

  validation {
    condition     = contains(["STANDARD", "NEARLINE", "COLDLINE", "ARCHIVE"], var.storage_class)
    error_message = "storage_class must be one of STANDARD, NEARLINE, COLDLINE, or ARCHIVE."
  }
}

variable "enable_versioning" {
  description = "Enable object versioning for data protection."
  type        = bool
  default     = true
}

variable "uniform_bucket_level_access" {
  description = "Enables Uniform bucket-level IAM access."
  type        = bool
  default     = true
}

variable "lifecycle_age_days" {
  description = "Optional number of days after which objects are automatically deleted (0 disables rule)."
  type        = number
  default     = 0
}

variable "force_destroy" {
  description = "Allow deleting bucket even when it contains objects (use true only in dev/sandbox)."
  type        = bool
  default     = false
}

variable "labels" {
  description = "Key-value resource labels to attach to the bucket."
  type        = map(string)
  default     = {}
}
