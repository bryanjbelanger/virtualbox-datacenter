output "vm_name" {
  value = vmware_fusion_vm.gateway.name
}

output "vm_uuid" {
  value = vmware_fusion_vm.gateway.uuid
}

output "status" {
  value = vmware_fusion_vm.gateway.status
}
