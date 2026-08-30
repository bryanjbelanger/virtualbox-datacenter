terraform {
  required_version = ">= 1.6.0"
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "~> 0.2.2"
    }
  }
}

provider "virtualbox" {
  # VirtualBox Hypervisor Provider
}
