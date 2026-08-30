output "gateway_vm_name" {
  value       = virtualbox_vm.gateway.name
  description = "Name of the provisioned hardened gateway VM"
}

output "talos_control_plane_ip" {
  value       = "10.0.10.10"
  description = "Static IP address for Talos control plane node"
}

output "talos_api_endpoint" {
  value       = "https://10.0.10.10:50000"
  description = "Talos gRPC Machine API endpoint"
}

output "k8s_api_endpoint" {
  value       = "https://10.0.10.10:6443"
  description = "Kubernetes API server endpoint"
}
