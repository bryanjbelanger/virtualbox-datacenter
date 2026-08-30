variable "hypervisor" {
  type        = string
  default     = "virtualbox"
  description = "Target hypervisor platform: 'virtualbox' or 'vmware'."

  validation {
    condition     = contains(["virtualbox", "vmware"], var.hypervisor)
    error_message = "hypervisor must be either 'virtualbox' or 'vmware'."
  }
}

variable "edge_network_name" {
  type        = string
  default     = "dc-edge-net"
  description = "Name of the host-only network that carries management traffic between the host and the data center."
}

variable "edge_network_cidr" {
  type        = string
  default     = "10.0.10.1/24"
  description = "Host-side address and prefix for the edge host-only network, in <host-ip>/<prefix> form as VBoxManage hostonlynet expects."

  validation {
    condition     = can(cidrnetmask(var.edge_network_cidr))
    error_message = "edge_network_cidr must be a valid IPv4 CIDR such as 10.0.10.1/24."
  }
}

variable "cluster_network_name" {
  type        = string
  default     = "dc-cluster-net"
  description = "Name of the VirtualBox internal network (intnet) carrying east-west cluster traffic. Internal networks are created implicitly by VirtualBox and have no host interface, which is what isolates them."
}

variable "gateway_disk_image" {
  type        = string
  description = "Path to the CIS-hardened Linux boot disk image (.vdi/.vmdk/.vhd) used for the gateway and load balancer. Note: an .ova is an archive, not a disk image - extract its disk first (tar -xf image.ova)."

  validation {
    condition     = can(regex("\\.(vdi|vmdk|vhd)$", lower(var.gateway_disk_image)))
    error_message = "gateway_disk_image must point at a .vdi, .vmdk or .vhd disk image, not an .ova archive."
  }
}

variable "talos_iso_path" {
  type        = string
  default     = "./cache/talos-v1.9.4-metal-amd64.iso"
  description = "Path to the Talos Linux boot ISO attached to every cluster node."

  validation {
    condition     = can(regex("\\.iso$", lower(var.talos_iso_path)))
    error_message = "talos_iso_path must point at an .iso file."
  }
}

variable "cluster_name" {
  type        = string
  default     = "vbox-dc"
  description = "Name prefix applied to Talos nodes and used as the Talos cluster name."
}

variable "worker_count" {
  type        = number
  default     = 1
  description = "Number of Talos worker nodes to provision."

  validation {
    condition     = var.worker_count >= 1 && var.worker_count <= 8
    error_message = "worker_count must be between 1 and 8."
  }
}

variable "control_plane_ip" {
  type        = string
  default     = "10.0.10.10"
  description = "Static edge-network address assigned to the first Talos control plane node by the gateway's DHCP reservation."
}

variable "load_balancer_ip" {
  type        = string
  default     = "10.0.10.100"
  description = "Edge-network VIP served by the HAProxy load balancer for the Kubernetes API and ingress."
}
