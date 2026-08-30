variable "hypervisor" {
  type    = string
  default = "virtualbox"
}

variable "cluster_name" {
  type    = string
  default = "vbox-dc"
}

variable "iso_path" {
  type = string
}

variable "edge_network_name" {
  type = string
}

variable "cluster_network_name" {
  type = string
}

variable "control_plane_count" {
  type    = number
  default = 1
}

variable "worker_count" {
  type    = number
  default = 1
}

variable "control_plane_cpus" {
  type    = number
  default = 2
}

variable "control_plane_memory_mb" {
  type    = number
  default = 2048
}

variable "control_plane_disk_mb" {
  type    = number
  default = 20480
}

variable "worker_cpus" {
  type    = number
  default = 2
}

variable "worker_memory_mb" {
  type    = number
  default = 3072
}

variable "worker_disk_mb" {
  type    = number
  default = 40960
}

module "vbox" {
  count                   = var.hypervisor == "virtualbox" ? 1 : 0
  source                  = "./virtualbox"
  cluster_name            = var.cluster_name
  iso_path                = var.iso_path
  edge_network_name       = var.edge_network_name
  cluster_network_name    = var.cluster_network_name
  control_plane_count     = var.control_plane_count
  worker_count            = var.worker_count
  control_plane_cpus      = var.control_plane_cpus
  control_plane_memory_mb = var.control_plane_memory_mb
  control_plane_disk_mb   = var.control_plane_disk_mb
  worker_cpus             = var.worker_cpus
  worker_memory_mb        = var.worker_memory_mb
  worker_disk_mb          = var.worker_disk_mb
}

module "vmware" {
  count                   = var.hypervisor == "vmware" ? 1 : 0
  source                  = "./vmware"
  cluster_name            = var.cluster_name
  iso_path                = var.iso_path
  edge_network_name       = var.edge_network_name
  cluster_network_name    = var.cluster_network_name
  control_plane_count     = var.control_plane_count
  worker_count            = var.worker_count
  control_plane_cpus      = var.control_plane_cpus
  control_plane_memory_mb = var.control_plane_memory_mb
  control_plane_disk_mb   = var.control_plane_disk_mb
  worker_cpus             = var.worker_cpus
  worker_memory_mb        = var.worker_memory_mb
  worker_disk_mb          = var.worker_disk_mb
}

output "cluster_name" {
  value = var.cluster_name
}

output "control_plane_vm_names" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].control_plane_vm_names : module.vmware[0].control_plane_vm_names
}

output "control_plane_vm_uuids" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].control_plane_vm_uuids : module.vmware[0].control_plane_vm_uuids
}

output "worker_vm_names" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].worker_vm_names : module.vmware[0].worker_vm_names
}

output "worker_vm_uuids" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].worker_vm_uuids : module.vmware[0].worker_vm_uuids
}
