resource "vmware_fusion_vm" "gateway" {
  name       = var.vm_name
  cpus       = var.cpus
  memory     = var.memory_mb
  disk_image = var.disk_image

  start_on_create = true

  network_adapter {
    type         = "nat"
    network_name = "nat"
  }

  network_adapter {
    type         = "custom"
    network_name = var.edge_network_name
    mac_address  = var.mac_address
  }

  network_adapter {
    type         = "custom"
    network_name = var.cluster_network_name
  }
}
