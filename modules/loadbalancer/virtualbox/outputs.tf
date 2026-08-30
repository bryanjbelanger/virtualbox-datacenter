output "vm_name" {
  value       = virtualbox_vm.loadbalancer.name
  description = "Name of the load balancer VM."
}

output "vm_uuid" {
  value       = virtualbox_vm.loadbalancer.uuid
  description = "VirtualBox UUID of the load balancer VM."
}

output "virtual_ip" {
  value       = var.virtual_ip
  description = "VIP served on the edge network."
}

output "haproxy_config" {
  value       = local.haproxy_config
  description = "Rendered HAProxy configuration for this VIP and its backends. Write it to /etc/haproxy/haproxy.cfg on the load balancer, e.g. tofu output -raw haproxy_config | ssh dc-lb 'sudo tee /etc/haproxy/haproxy.cfg'."
}
