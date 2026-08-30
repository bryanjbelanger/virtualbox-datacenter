variable "vm_name" {
  type    = string
  default = "dc-lb"
}

variable "cluster_network_name" {
  type    = string
  default = "dc-cluster-net"
}

variable "backend_cp_ips" {
  type    = list(string)
  default = ["10.0.20.10"]
}

resource "virtualbox_vm" "loadbalancer" {
  name   = var.vm_name
  image  = var.ova_path
  cpus   = 1
  memory = "1024 mib"

  network_adapter {
    type           = "intnet"
    host_interface = var.cluster_network_name
  }
}

variable "ova_path" {
  type = string
}

output "lb_ip" {
  value = "10.0.20.100"
}
