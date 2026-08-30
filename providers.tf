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
  # Drives VBoxManage on local host
}
