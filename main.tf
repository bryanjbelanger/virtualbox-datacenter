# Data center composition.
#
# depends_on on virtualbox_network.edge is explicit because the VM resources
# reference the network only by name, not by attribute - without it OpenTofu
# would be free to create a VM before the host-only network exists.

module "gateway" {
  source = "./modules/gateway-dns"

  vm_name              = "dc-gateway"
  disk_image           = var.gateway_disk_image
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name

  depends_on = [virtualbox_network.edge]
}

module "talos_cluster" {
  source = "./modules/talos-cluster"

  cluster_name         = var.cluster_name
  iso_path             = var.talos_iso_path
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name
  control_plane_count  = 1
  worker_count         = var.worker_count

  depends_on = [virtualbox_network.edge]
}

module "loadbalancer" {
  source = "./modules/loadbalancer"

  vm_name                   = "dc-lb"
  disk_image                = var.gateway_disk_image
  edge_network_name         = var.edge_network_name
  cluster_network_name      = var.cluster_network_name
  virtual_ip                = var.load_balancer_ip
  backend_control_plane_ips = [var.control_plane_ip]

  depends_on = [virtualbox_network.edge, module.talos_cluster]
}
