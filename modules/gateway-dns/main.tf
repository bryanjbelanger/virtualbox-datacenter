variable "hypervisor" {
  type    = string
  default = "virtualbox"
}

variable "vm_name" {
  type    = string
  default = "dc-gateway"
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

variable "cpus" {
  type    = number
  default = 1
}

variable "memory_mb" {
  type    = number
  default = 1024
}

variable "mac_address" {
  type    = string
  default = null
}

module "vbox" {
  count                = var.hypervisor == "virtualbox" ? 1 : 0
  source               = "./virtualbox"
  vm_name              = var.vm_name
  disk_image           = var.disk_image
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name
  cpus                 = var.cpus
  memory_mb            = var.memory_mb
  mac_address          = var.mac_address
}

module "vmware" {
  count                = var.hypervisor == "vmware" ? 1 : 0
  source               = "./vmware"
  vm_name              = var.vm_name
  disk_image           = var.disk_image
  edge_network_name    = var.edge_network_name
  cluster_network_name = var.cluster_network_name
  cpus                 = var.cpus
  memory_mb            = var.memory_mb
  mac_address          = var.mac_address
}

output "vm_name" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].vm_name : module.vmware[0].vm_name
}

output "vm_uuid" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].vm_uuid : module.vmware[0].vm_uuid
}

output "status" {
  value = var.hypervisor == "virtualbox" ? module.vbox[0].status : module.vmware[0].status
}
