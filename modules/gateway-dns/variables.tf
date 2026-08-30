variable "vm_name" {
  type        = string
  default     = "dc-gateway"
  description = "Name of the gateway virtual machine."
}

variable "disk_image" {
  type        = string
  description = "Path to the CIS-hardened Linux boot disk image cloned for this VM."
}

variable "edge_network_name" {
  type        = string
  description = "Host-only network the gateway's management adapter attaches to."
}

variable "cluster_network_name" {
  type        = string
  description = "Internal network the gateway's south-bound adapter attaches to."
}

variable "os_type" {
  type        = string
  default     = "Ubuntu_64"
  description = "VirtualBox guest OS type identifier (VBoxManage list ostypes)."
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

variable "mac_address" {
  type        = string
  default     = null
  description = "Optional pre-seeded MAC for the edge adapter, as 12 uppercase hex digits with no separators. Pre-seeding lets the DHCP reservation for this host be written before the VM ever boots."

  validation {
    condition     = var.mac_address == null || can(regex("^[0-9A-F]{12}$", coalesce(var.mac_address, "000000000000")))
    error_message = "mac_address must be 12 uppercase hexadecimal digits with no separators, e.g. 080027AB12CD."
  }
}
