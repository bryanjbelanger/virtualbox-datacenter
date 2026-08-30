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
