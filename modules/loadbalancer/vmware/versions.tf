terraform {
  required_version = ">= 1.6.0"

  required_providers {
    vmware = {
      source  = "bryanjbelanger/vmware-fusion"
      version = ">= 0.1.0"
    }
  }
}
