module "gateway" {
  source               = "./modules/gateway-dns"
  hypervisor           = var.hypervisor
  vm_name              = "dc-gateway"
  disk_image           = var.gateway_disk_image
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name
}

module "talos_cluster" {
  source               = "./modules/talos-cluster"
  hypervisor           = var.hypervisor
  cluster_name         = var.cluster_name
  iso_path             = var.talos_iso_path
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name
  control_plane_count  = 1
  worker_count         = var.worker_count
}

module "loadbalancer" {
  source                    = "./modules/loadbalancer"
  hypervisor                = var.hypervisor
  vm_name                   = "dc-lb"
  disk_image                = var.gateway_disk_image
  edge_network_name         = var.edge_network_name
  cluster_network_name      = var.cluster_network_name
  virtual_ip                = var.load_balancer_ip
  backend_control_plane_ips = [var.control_plane_ip]
  depends_on                = [module.talos_cluster]
}
