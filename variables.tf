variable "edge_network_cidr" {
  type        = string
  default     = "10.0.10.0/24"
  description = "CIDR block for the edge NAT network"
}

variable "cluster_network_cidr" {
  type        = string
  default     = "10.0.20.0/24"
  description = "CIDR block for the private internal cluster network"
}

variable "gateway_ova_path" {
  type        = string
  default     = "/Users/bryanbelanger/Projects/cis-hardened-images/build/packer/cis-ubuntu2404-virtualbox-amd64.ova"
  description = "Path to CIS hardened Linux gateway OVA image"
}

variable "talos_iso_path" {
  type        = string
  default     = "./cache/talos-v1.9.4-nocloud-amd64.iso"
  description = "Path to Talos Linux boot ISO"
}
