# VirtualBox Local Data Center Blueprint & Architecture

## Overview
A production-grade, secure local data center environment running on VirtualBox. Incorporates hardened Linux infrastructure VMs alongside an immutable, API-driven Talos Linux Kubernetes cluster.

---

## Access & Communication Patterns

### 1. Talos Linux Nodes (API-Driven, No SSH)
* **Design:** Talos Linux is immutable and minimal with no SSH daemon, no shell, and no console login.
* **Management Channel:**
  * **Talos Machine API:** `talosctl` over gRPC port `50000`.
  * **Kubernetes API:** `kubectl` over HTTPS port `6443`.
* **Host Access:** NAT network port forwards:
  * Host `50000 -> 10.0.10.10:50000` (Talos Control Plane API)
  * Host `6443 -> 10.0.10.10:6443` (Kubernetes API)

### 2. Hardened Infrastructure VMs (Gateway / Jump Host / Edge)
* **Primary Channel:** Key-based SSH (port `22` forwarded to host `2222`).
* **Out-of-Band Channel:** `VBoxManage guestcontrol` for zero-network execution via Guest Additions if needed.

---

## Network Architecture & Segmentation

```text
Host System (macOS)
 │
 ├── [NAT Network: "dc-edge-net" (10.0.10.0/24)]  <-- Gateway & External Ingress
 │    ├── Host Port 2222 ──> Gateway VM (SSH :22)
 │    ├── Host Port 50000 ─> Talos Control Plane (Talos API :50000)
 │    └── Host Port 6443 ──> Talos Control Plane (K8s API :6443)
 │
 └── [Internal Network: "dc-cluster-net" (10.0.20.0/24)] <-- Private Subnet
      ├── Gateway VM (10.0.20.2)
      ├── Talos Control Plane 1 (10.0.20.10)
      └── Talos Worker 1 (10.0.20.20)
```

### Subnet Allocation
1. **`dc-edge-net` (`10.0.10.0/24`):** Outbound internet access and public-facing port forwards.
2. **`dc-cluster-net` (`10.0.20.0/24`):** Isolated internal network for inter-node communication, internal etcd traffic, and private services.

---

## Planned VM Inventory

| VM Name | Role | OS | Specs | Networks |
| :--- | :--- | :--- | :--- | :--- |
| **`dc-gateway`** | Firewall / Ingress / Jump Host | CIS Hardened Linux (`cis-hardened-images`) | 1 CPU / 1GB RAM | `dc-edge-net`, `dc-cluster-net` |
| **`talos-cp-1`** | Talos Control Plane | Talos Linux | 2 CPUs / 2GB RAM | `dc-edge-net`, `dc-cluster-net` |
| **`talos-worker-1`** | Talos Worker Node | Talos Linux | 2 CPUs / 3GB RAM | `dc-cluster-net` |

---

## Required Skills Suite Dependencies
Before bootstrapping the data center, the following Pi skills suites must be published and linked:
* `@bryanjbelanger/virtualbox-skills` (Already published v1.0.0)
* `@bryanjbelanger/talos-skills` (In progress)
* `@bryanjbelanger/argocd-skills` (In progress)
