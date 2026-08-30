variable "cluster_name" {
  type    = string
  default = "vbox-dc"
}

variable "iso_path" {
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

resource "virtualbox_vm" "talos_cp_1" {
  name   = "${var.cluster_name}-cp-1"
  image  = var.iso_path
  cpus   = 2
  memory = "2048 mib"

  network_adapter {
    type           = "natnetwork"
    host_interface = var.edge_network_name
  }

  network_adapter {
    type           = "intnet"
    host_interface = var.cluster_network_name
  }
}

resource "virtualbox_vm" "talos_worker_1" {
  name   = "${var.cluster_name}-worker-1"
  image  = var.iso_path
  cpus   = 2
  memory = "3072 mib"

  network_adapter {
    type           = "intnet"
    host_interface = var.cluster_network_name
  }
}

output "control_plane_ip" {
  value = "10.0.10.10"
}

output "worker_ip" {
  value = "10.0.20.20"
}
