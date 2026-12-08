module "test_vm_stack" {
  source = "../../../terraform_modules/compute_instance"

  project_id       = var.project_id
  instance_name    = var.instance_name
  zone             = var.zone
  machine_type     = var.machine_type
  boot_image       = var.boot_image
  disk_size_gb     = var.disk_size_gb
  disk_type        = var.disk_type
  network          = var.network
  subnetwork       = var.subnetwork
  assign_public_ip = var.assign_public_ip
  network_tags     = var.network_tags
  labels           = var.labels
}
