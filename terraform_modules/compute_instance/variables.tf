variable "project_id" {
  description = "GCP Project ID where the Compute Engine VM will be created."
  type        = string
}

variable "instance_name" {
  description = "Hostname/name of the Compute Engine VM instance (lowercase RFC1035)."
  type        = string
}

variable "zone" {
  description = "GCP Compute Engine zone (e.g., us-central1-a, asia-south1-b)."
  type        = string
}

variable "machine_type" {
  description = "Compute Engine machine type (e.g., e2-medium, e2-standard-4, n2-standard-2)."
  type        = string
  default     = "e2-medium"
}

variable "boot_image" {
  description = "OS boot image family/URI."
  type        = string
  default     = "debian-cloud/debian-12"
}

variable "disk_size_gb" {
  description = "Boot persistent disk size in GB."
  type        = number
  default     = 30
}

variable "disk_type" {
  description = "Boot persistent disk type (pd-balanced, pd-ssd, pd-standard)."
  type        = string
  default     = "pd-balanced"
}

variable "network" {
  description = "VPC network name or self_link to attach the instance to."
  type        = string
  default     = "default"
}

variable "subnetwork" {
  description = "Optional subnetwork name or self_link (leave empty when using auto-mode default network)."
  type        = string
  default     = ""
}

variable "assign_public_ip" {
  description = "Whether to attach an ephemeral external IPv4 address."
  type        = bool
  default     = false
}

variable "network_tags" {
  description = "List of network firewall tags to apply to the VM."
  type        = list(string)
  default     = []
}

variable "labels" {
  description = "Key-value labels to attach to the VM."
  type        = map(string)
  default     = {}
}
