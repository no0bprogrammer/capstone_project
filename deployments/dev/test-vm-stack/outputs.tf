output "instance_id" {
  description = "Unique identifier of the GCE VM instance."
  value       = module.test_vm_stack.instance_id
}

output "internal_ip" {
  description = "Primary internal IPv4 address assigned to the VM."
  value       = module.test_vm_stack.internal_ip
}

output "self_link" {
  description = "Self link of the GCE VM instance."
  value       = module.test_vm_stack.self_link
}
