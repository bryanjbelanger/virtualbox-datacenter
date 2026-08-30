# Edge gateway: NAT egress, internal DNS (dnsmasq) and NTP for the data center.
#
# Adapter order is load-bearing - it maps to nic1..nic3 and therefore to the
# guest's enp0s3/enp0s8/enp0s9:
#   nic1 nat         -> outbound internet, the ONLY path off the host
#   nic2 hostonlynet -> management plane, reachable from the host
#   nic3 intnet      -> south-bound leg into the isolated cluster network
resource "virtualbox_vm" "gateway" {
  name    = var.vm_name
  os_type = var.os_type
  cpus    = var.cpus
  memory  = var.memory_mb

  disk_image = var.disk_image

  start_on_create = true

  network_adapter {
    type     = "nat"
    nic_type = "virtio"
  }

  network_adapter {
    type         = "hostonlynet"
    network_name = var.edge_network_name
    nic_type     = "virtio"
    mac_address  = var.mac_address
  }

  network_adapter {
    type         = "intnet"
    network_name = var.cluster_network_name
    nic_type     = "virtio"
  }
}
