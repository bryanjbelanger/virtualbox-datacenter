# L4 load balancer fronting the Kubernetes API, the Talos machine API and
# cluster ingress.
#
# It is dual-homed on purpose: the VIP lives on the host-only edge network so
# the host can reach it, while the backends are reached over the isolated
# internal network. Nothing here bridges the two - HAProxy proxies, it does not
# route, so the cluster network stays unreachable from the host.
#
# Adapter order maps to nic1/nic2:
#   nic1 hostonlynet -> VIP / management
#   nic2 intnet      -> backends
resource "virtualbox_vm" "loadbalancer" {
  name    = var.vm_name
  os_type = var.os_type
  cpus    = var.cpus
  memory  = var.memory_mb

  disk_image = var.disk_image

  start_on_create = true

  network_adapter {
    type         = "hostonlynet"
    network_name = var.edge_network_name
    nic_type     = "virtio"
  }

  network_adapter {
    type         = "intnet"
    network_name = var.cluster_network_name
    nic_type     = "virtio"
  }
}

locals {
  haproxy_config = templatefile("${path.module}/templates/haproxy.cfg.tftpl", {
    virtual_ip        = var.virtual_ip
    control_plane_ips = var.backend_control_plane_ips
    worker_ips        = var.backend_worker_ips
  })
}
