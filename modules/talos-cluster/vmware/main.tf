resource "vmware_fusion_vm" "control_plane" {
  count = var.control_plane_count

  name         = "${var.cluster_name}-cp-${count.index + 1}"
  cpus         = var.control_plane_cpus
  memory       = var.control_plane_memory_mb
  iso_path     = var.iso_path
  disk_size_mb = var.control_plane_disk_mb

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

resource "vmware_fusion_vm" "worker" {
  count = var.worker_count

  name         = "${var.cluster_name}-worker-${count.index + 1}"
  cpus         = var.worker_cpus
  memory       = var.worker_memory_mb
  iso_path     = var.iso_path
  disk_size_mb = var.worker_disk_mb

  start_on_create = true

  network_adapter {
    type         = "custom"
    network_name = var.cluster_network_name
  }
}
