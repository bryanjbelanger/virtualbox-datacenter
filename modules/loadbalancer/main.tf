variable "hypervisor" {
  type    = string
  default = "virtualbox"
}

variable "vm_name" {
  type    = string
  default = "dc-lb"
}

variable "disk_image" {
  type = string
}

variable "edge_network_name" {
  type = string
}

variable "cluster_network_name" {
  type = string
}

variable "virtual_ip" {
  type = string
}

variable "backend_control_plane_ips" {
  type = list(string)
}

variable "backend_worker_ips" {
  type    = list(string)
  default = []
}

variable "cpus" {
  type    = number
  default = 1
}

variable "memory_mb" {
  type    = number
  default = 1024
}

module "vbox" {
  count                     = var.hypervisor == "virtualbox" ? 1 : 0
  source                    = "./virtualbox"
  vm_name                   = var.vm_name
  disk_image                = var.disk_image
  edge_network_name         = var.edge_network_name
  cluster_network_name      = var.cluster_network_name
  virtual_ip                = var.virtual_ip
  backend_control_plane_ips = var.backend_control_plane_ips
  backend_worker_ips        = var.backend_worker_ips
  cpus                      = var.cpus
  memory_mb                 = var.memory_mb
}

module "vmware" {
  count                     = var.hypervisor == "vmware" ? 1 : 0
  source                    = "./vmware"
  vm_name                   = var.vm_name
  disk_image                = var.disk_image
  edge_network_name         = var.edge_network_name
  cluster_network_name      = var.cluster_network_name
  virtual_ip                = var.virtual_ip
  backend_control_plane_ips = var.backend_control_plane_ips
  backend_worker_ips        = var.backend_worker_ips
  cpus                      = var.cpus
  memory_mb                 = var.memory_mb
}

output "vm_name" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].vm_name : module.vmware[0].vm_name
}

output "vm_uuid" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].vm_uuid : module.vmware[0].vm_uuid
}

output "virtual_ip" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].virtual_ip : module.vmware[0].virtual_ip
}

output "haproxy_config" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].haproxy_config : module.vmware[0].haproxy_config
}
