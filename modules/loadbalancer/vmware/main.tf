resource "vmware_fusion_vm" "loadbalancer" {
  name       = var.vm_name
  cpus       = var.cpus
  memory     = var.memory_mb
  disk_image = var.disk_image

  start_on_create = true

  network_adapter {
    type         = "custom"
    network_name = var.edge_network_name
  }

  network_adapter {
    type         = "custom"
    network_name = var.cluster_network_name
  }
}

locals {
  haproxy_config = templatefile("${path.module}/../templates/haproxy.cfg.tftpl", {
    virtual_ip        = var.virtual_ip
    control_plane_ips = var.backend_control_plane_ips
    worker_ips        = var.backend_worker_ips
  })
}
