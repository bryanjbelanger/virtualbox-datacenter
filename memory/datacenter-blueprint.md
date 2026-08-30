# VirtualBox & VMware OpenTofu Local Data Center Blueprint

## Overview
A production-grade, secure, hypervisor-agnostic local data center infrastructure provisioned via **OpenTofu** (`@bryanjbelanger/opentofu-skills`). Incorporates hardened Linux infrastructure VMs (Gateway/DNS, HAProxy Load Balancer) alongside an immutable, API-driven Talos Linux Kubernetes cluster with GitOps management via Argo CD.

---

## OpenTofu Provider Architecture
Built using custom terraform providers (`bryanjbelanger/virtualbox` and `bryanjbelanger/vmware`). OpenTofu decouples execution logic into modular components:

```text
virtualbox-datacenter/
├── main.tf                    <-- Instantiates modules
├── providers.tf               <-- Hypervisor selection (bryanjbelanger/virtualbox)
├── variables.tf               <-- Network subnets, OVA & ISO image paths
├── outputs.tf                 <-- Exports DNS IPs, Load Balancer VIPs, K8s API
└── modules/
    ├── gateway-dns/           <-- Hardened Gateway + DNS (`dnsmasq`) + NTP
    ├── loadbalancer/          <-- L4/L7 HAProxy Load Balancer (K8s API & Ingress VIPs)
    └── talos-cluster/         <-- Talos Control Plane & Workers
```

---

## Complete Data Center Topology & Services

```text
               Host Machine (macOS)
                        │
                        ▼ [Host Port Forwarding]
 ┌─────────────────────────────────────────────────────────────┐
 │ Edge Router & Gateway VM (`dc-gateway`)                     │
 │  • Firewall / NAT / Jump Host                               │
 │  • Internal DNS Server (`datacenter.local`)                 │
 │  • Internal NTP Time Server                                 │
 └──────────────────────────────┬──────────────────────────────┘
                                │ [Private Internal Subnet 10.0.20.0/24]
       ┌────────────────────────┼────────────────────────┐
       ▼                        ▼                        ▼
┌───────────────┐     ┌───────────────────┐     ┌───────────────────┐
│ Load Balancer │     │ Talos Control     │     │ Talos Worker      │
│ (`dc-lb`)     │     │ Plane Nodes       │     │ Nodes             │
│ • HAProxy L4  │     │ • K8s Control     │     │ • Workloads       │
│   VIP (6443)  │     │   Plane           │     │ • Argo CD Apps    │
│ • Traefik L7  │     │ • Talos gRPC API  │     │                   │
│   Ingress VIP │     │   (50000)         │     │                   │
└───────────────┘     └───────────────────┘     └───────────────────┘
```

---

## Provisioning Workflow

```bash
# 1. Initialize OpenTofu Provider Plugins & Modules
npm run tofu-init

# 2. Plan Infrastructure
npm run tofu-plan

# 3. Apply Infrastructure (Creates VMs & Networks)
npm run tofu-apply

# 4. Bootstrap Talos K8s Cluster via talosctl
npm run bootstrap-cluster
```
