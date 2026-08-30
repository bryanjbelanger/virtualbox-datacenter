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
