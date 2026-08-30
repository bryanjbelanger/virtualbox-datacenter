variable "cluster_name" {
  type        = string
  default     = "vbox-dc"
  description = "Name prefix for node VMs and the Talos cluster name."
}

variable "iso_path" {
  type        = string
  description = "Path to the Talos Linux boot ISO attached to every node."
}

variable "edge_network_name" {
  type        = string
  description = "Host-only network used for the control plane management leg (talosctl / kubectl reachability)."
}

variable "cluster_network_name" {
  type        = string
  description = "Internal network carrying east-west cluster traffic."
}

variable "control_plane_count" {
  type        = number
  default     = 1
  description = "Number of control plane nodes. Use 1 or 3 - an even count cannot form an etcd quorum."

  validation {
    condition     = contains([1, 3, 5], var.control_plane_count)
    error_message = "control_plane_count must be 1, 3 or 5 so that etcd can hold quorum."
  }
}

variable "worker_count" {
  type        = number
  default     = 1
  description = "Number of worker nodes."

  validation {
    condition     = var.worker_count >= 1
    error_message = "worker_count must be at least 1."
  }
}

variable "control_plane_cpus" {
  type        = number
  default     = 2
  description = "vCPUs per control plane node. Talos requires at least 2."

  validation {
    condition     = var.control_plane_cpus >= 2
    error_message = "Talos control plane nodes require at least 2 vCPUs."
  }
}

variable "control_plane_memory_mb" {
  type        = number
  default     = 2048
  description = "RAM per control plane node in MiB. Talos requires at least 2048."

  validation {
    condition     = var.control_plane_memory_mb >= 2048
    error_message = "Talos control plane nodes require at least 2048 MiB of RAM."
  }
}

variable "control_plane_disk_mb" {
  type        = number
  default     = 20480
  description = "Installation disk size per control plane node in MiB. Talos installs to this disk; without it the node has nowhere to persist and stays in maintenance mode."
}

variable "worker_cpus" {
  type        = number
  default     = 2
  description = "vCPUs per worker node."
}

variable "worker_memory_mb" {
  type        = number
  default     = 3072
  description = "RAM per worker node in MiB. Talos requires at least 2048."

  validation {
    condition     = var.worker_memory_mb >= 2048
    error_message = "Talos worker nodes require at least 2048 MiB of RAM."
  }
}

variable "worker_disk_mb" {
  type        = number
  default     = 40960
  description = "Installation disk size per worker node in MiB."
}
