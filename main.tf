module "gateway" {
  source               = "./modules/gateway-dns"
  vm_name              = "dc-gateway"
  ova_path             = var.gateway_ova_path
  edge_network_name    = "dc-edge-net"
  cluster_network_name = "dc-cluster-net"
}

module "loadbalancer" {
  source               = "./modules/loadbalancer"
  vm_name              = "dc-lb"
  ova_path             = var.gateway_ova_path
  cluster_network_name = "dc-cluster-net"
  backend_cp_ips       = [module.talos_cluster.control_plane_ip]
}

module "talos_cluster" {
  source               = "./modules/talos-cluster"
  cluster_name         = "vbox-dc"
  iso_path             = var.talos_iso_path
  edge_network_name    = "dc-edge-net"
  cluster_network_name = "dc-cluster-net"
}
