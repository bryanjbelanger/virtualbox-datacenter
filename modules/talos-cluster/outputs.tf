output "cluster_name" {
  value       = var.cluster_name
  description = "Talos cluster name."
}

output "control_plane_vm_names" {
  value       = virtualbox_vm.control_plane[*].name
  description = "Names of the control plane VMs."
}

output "control_plane_vm_uuids" {
  value       = virtualbox_vm.control_plane[*].uuid
  description = "VirtualBox UUIDs of the control plane VMs."
}

output "worker_vm_names" {
  value       = virtualbox_vm.worker[*].name
  description = "Names of the worker VMs."
}

output "worker_vm_uuids" {
  value       = virtualbox_vm.worker[*].uuid
  description = "VirtualBox UUIDs of the worker VMs."
}
