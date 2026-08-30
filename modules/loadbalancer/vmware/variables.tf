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
