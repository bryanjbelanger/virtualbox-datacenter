output "vm_name" {
  value = vmware_fusion_vm.loadbalancer.name
}

output "vm_uuid" {
  value = vmware_fusion_vm.loadbalancer.uuid
}

output "virtual_ip" {
  value = var.virtual_ip
}

output "haproxy_config" {
  value = local.haproxy_config
}
