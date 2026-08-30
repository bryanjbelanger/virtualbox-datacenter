output "vm_name" {
  value       = virtualbox_vm.gateway.name
  description = "Name of the gateway VM."
}

output "vm_uuid" {
  value       = virtualbox_vm.gateway.uuid
  description = "VirtualBox UUID of the gateway VM."
}

output "status" {
  value       = virtualbox_vm.gateway.status
  description = "Current power state reported by VirtualBox."
}
