variable "vm_name" {
  type        = string
  default     = "dc-lb"
  description = "Name of the load balancer virtual machine."
}

variable "disk_image" {
  type        = string
  description = "Path to the CIS-hardened Linux boot disk image cloned for this VM."
}

variable "edge_network_name" {
  type        = string
  description = "Host-only network on which the VIP is advertised, so the host can reach the Kubernetes API and ingress."
}

variable "cluster_network_name" {
  type        = string
  description = "Internal network used to reach the backend control plane and worker nodes."
}

variable "virtual_ip" {
  type        = string
  description = "Edge-network VIP the load balancer answers on."

  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}$", var.virtual_ip))
    error_message = "virtual_ip must be a bare IPv4 address."
  }
}

variable "backend_control_plane_ips" {
  type        = list(string)
  description = "Control plane addresses proxied for the Kubernetes API (6443) and Talos API (50000)."

  validation {
    condition     = length(var.backend_control_plane_ips) > 0
    error_message = "At least one control plane backend is required, otherwise the VIP would answer with no upstream."
  }
}

variable "backend_worker_ips" {
  type        = list(string)
  default     = []
  description = "Worker addresses proxied for HTTP/HTTPS ingress (80/443)."
}

variable "os_type" {
  type        = string
  default     = "Ubuntu_64"
  description = "VirtualBox guest OS type identifier."
}

variable "cpus" {
  type        = number
  default     = 1
  description = "vCPU count."
}

variable "memory_mb" {
  type        = number
  default     = 1024
  description = "RAM in MiB."
}
