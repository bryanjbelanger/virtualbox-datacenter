# Edge management network.
#
# Host-only is deliberate: it gives the host a routable interface into the data
# center without exposing any VM to the LAN, and it removes the need for the
# per-port NAT forwards the previous design relied on.
#
# DHCP is scoped to .100-.199 so that .2-.99 stays free for the static
# infrastructure addresses (gateway, control plane, load balancer VIP).
resource "virtualbox_network" "edge" {
  name          = var.edge_network_name
  network_cidr  = var.edge_network_cidr
  dhcp          = true
  dhcp_lower_ip = cidrhost(var.edge_network_cidr, 100)
  dhcp_upper_ip = cidrhost(var.edge_network_cidr, 199)
}

# The cluster network (var.cluster_network_name) is a VirtualBox *internal*
# network. VirtualBox materialises intnets on first use by an adapter, so there
# is no resource to declare here - and no host interface, which is exactly the
# isolation property we want for east-west cluster traffic.
