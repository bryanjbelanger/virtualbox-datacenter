# Edge management network for VirtualBox
resource "virtualbox_network" "edge" {
  count         = var.hypervisor == "virtualbox" ? 1 : 0
  name          = var.edge_network_name
  network_cidr  = var.edge_network_cidr
  dhcp          = true
  dhcp_lower_ip = cidrhost(var.edge_network_cidr, 100)
  dhcp_upper_ip = cidrhost(var.edge_network_cidr, 199)
}

# Edge management network for VMware Fusion
resource "vmware_fusion_network" "edge" {
  count        = var.hypervisor == "vmware" ? 1 : 0
  name         = var.edge_network_name
  network_cidr = var.edge_network_cidr
  dhcp         = true
}
