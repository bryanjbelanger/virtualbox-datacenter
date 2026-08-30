terraform {
  required_version = ">= 1.6.0"

  required_providers {
    virtualbox = {
      source  = "bryanjbelanger/virtualbox"
      version = ">= 0.1.0"
    }
  }
}

provider "virtualbox" {
  # Drives the local VBoxManage CLI. Set vboxmanage_path only if VBoxManage
  # is not on PATH (see provider schema: vboxmanage_path).
}
