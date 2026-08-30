variable "vm_name" {
  type    = string
  default = "dc-gateway"
}

variable "ova_path" {
  type = string
}

variable "edge_network_name" {
  type    = string
  default = "dc-edge-net"
}

variable "cluster_network_name" {
  type    = string
  default = "dc-cluster-net"
}

resource "virtualbox_vm" "gateway" {
  name   = var.vm_name
  image  = var.ova_path
  cpus   = 1
  memory = "1024 mib"

  network_adapter {
    type           = "natnetwork"
    host_interface = var.edge_network_name
  }

  network_adapter {
    type           = "intnet"
    host_interface = var.cluster_network_name
  }
}

output "vm_id" {
  value = virtualbox_vm.gateway.id
}

output "vm_name" {
  value = virtualbox_vm.gateway.name
}
