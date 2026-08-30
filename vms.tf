# Hardened CIS Linux Gateway VM
resource "virtualbox_vm" "gateway" {
  name   = "dc-gateway"
  image  = var.gateway_ova_path
  cpus   = 1
  memory = "1024 mib"

  network_adapter {
    type           = "natnetwork"
    host_interface = "dc-edge-net"
  }

  network_adapter {
    type           = "intnet"
    host_interface = "dc-cluster-net"
  }
}

# Talos Linux Control Plane Node
resource "virtualbox_vm" "talos_cp_1" {
  name   = "talos-cp-1"
  image  = var.talos_iso_path
  cpus   = 2
  memory = "2048 mib"

  network_adapter {
    type           = "natnetwork"
    host_interface = "dc-edge-net"
  }

  network_adapter {
    type           = "intnet"
    host_interface = "dc-cluster-net"
  }
}

# Talos Linux Worker Node
resource "virtualbox_vm" "talos_worker_1" {
  name   = "talos-worker-1"
  image  = var.talos_iso_path
  cpus   = 2
  memory = "3072 mib"

  network_adapter {
    type           = "intnet"
    host_interface = "dc-cluster-net"
  }
}
