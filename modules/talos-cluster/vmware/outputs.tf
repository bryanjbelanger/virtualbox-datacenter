output "cluster_name" {
  value = var.cluster_name
}

output "control_plane_vm_names" {
  value = vmware_fusion_vm.control_plane[*].name
}

output "control_plane_vm_uuids" {
  value = vmware_fusion_vm.control_plane[*].uuid
}

output "worker_vm_names" {
  value = vmware_fusion_vm.worker[*].name
}

output "worker_vm_uuids" {
  value = vmware_fusion_vm.worker[*].uuid
}
