# Talos Linux nodes.
#
# Every node gets a real install disk (disk_size_mb). Booting the ISO alone
# leaves Talos in maintenance mode with nothing to install onto, which is the
# usual cause of a bootstrap that never completes.
#
# Control plane nodes are dual-homed: nic1 on the host-only edge network so
# talosctl/kubectl can reach the machine API, nic2 on the isolated internal
# network for etcd and pod traffic.
resource "virtualbox_vm" "control_plane" {
  count = var.control_plane_count

  name    = "${var.cluster_name}-cp-${count.index + 1}"
  os_type = "Linux_64"
  cpus    = var.control_plane_cpus
  memory  = var.control_plane_memory_mb

  iso_path           = var.iso_path
  disk_size_mb       = var.control_plane_disk_mb
  storage_controller = "SATA"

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

# Workers sit on the internal network only. They have no host-facing interface
# and no NAT adapter: egress is expected to go through the gateway VM. That is
# the point of the design - a compromised workload has no direct path out.
resource "virtualbox_vm" "worker" {
  count = var.worker_count

  name    = "${var.cluster_name}-worker-${count.index + 1}"
  os_type = "Linux_64"
  cpus    = var.worker_cpus
  memory  = var.worker_memory_mb

  iso_path           = var.iso_path
  disk_size_mb       = var.worker_disk_mb
  storage_controller = "SATA"

  start_on_create = true

  network_adapter {
    type         = "intnet"
    network_name = var.cluster_network_name
    nic_type     = "virtio"
  }
}
