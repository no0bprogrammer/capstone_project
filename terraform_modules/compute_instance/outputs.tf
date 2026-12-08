output "instance_id" {
  description = "Unique identifier of the GCE VM instance."
  value       = google_compute_instance.vm.instance_id
}

output "internal_ip" {
  description = "Primary internal IPv4 address assigned to the VM."
  value       = google_compute_instance.vm.network_interface[0].network_ip
}

output "self_link" {
  description = "Self link of the GCE VM instance."
  value       = google_compute_instance.vm.self_link
}
