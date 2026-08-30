output "edge_network" {
  value = {
    name = virtualbox_network.edge.name
    cidr = virtualbox_network.edge.network_cidr
    dhcp = "${virtualbox_network.edge.dhcp_lower_ip} - ${virtualbox_network.edge.dhcp_upper_ip}"
  }
  description = "Host-only edge network the host uses to reach the data center."
}

output "gateway_vm_name" {
  value       = module.gateway.vm_name
  description = "Name of the hardened gateway / DNS / NTP VM."
}

output "control_plane_vm_names" {
  value       = module.talos_cluster.control_plane_vm_names
  description = "Talos control plane VM names."
}

output "worker_vm_names" {
  value       = module.talos_cluster.worker_vm_names
  description = "Talos worker VM names."
}

output "load_balancer_vip" {
  value       = module.loadbalancer.virtual_ip
  description = "VIP fronting the Kubernetes API, Talos API and cluster ingress."
}

output "haproxy_config" {
  value       = module.loadbalancer.haproxy_config
  description = "Rendered HAProxy config to install on the load balancer VM."
}

output "talos_api_endpoint" {
  value       = "https://${module.loadbalancer.virtual_ip}:50000"
  description = "Talos machine API endpoint, via the load balancer VIP."
}

output "k8s_api_endpoint" {
  value       = "https://${module.loadbalancer.virtual_ip}:6443"
  description = "Kubernetes API endpoint, via the load balancer VIP."
}
