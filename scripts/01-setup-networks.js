#!/usr/bin/env node
import { execSync } from "child_process";

function run(cmd) {
  try {
    return execSync(cmd, { encoding: "utf-8" }).trim();
  } catch (err) {
    return err.stdout || err.stderr || err.message;
  }
}

console.log("=== 1. Setting up VirtualBox Data Center Networks ===");

// 1. Check if dc-edge-net exists
const existingNats = run("VBoxManage natnetwork list");
if (!existingNats.includes("dc-edge-net")) {
  console.log("Creating NAT Network 'dc-edge-net' (10.0.10.0/24)...");
  run("VBoxManage natnetwork add --netname dc-edge-net --network 10.0.10.0/24 --enable --dhcp on");
} else {
  console.log("NAT Network 'dc-edge-net' already exists.");
}

// 2. Add Port Forwarding Rules
console.log("Configuring Port Forwarding rules on 'dc-edge-net'...");
const pfRules = [
  { name: "ssh-gateway", proto: "tcp", hostPort: 2222, guestIp: "10.0.10.2", guestPort: 22 },
  { name: "talos-api", proto: "tcp", hostPort: 50000, guestIp: "10.0.10.10", guestPort: 50000 },
  { name: "k8s-api", proto: "tcp", hostPort: 6443, guestIp: "10.0.10.10", guestPort: 6443 },
  { name: "argocd-ui", proto: "tcp", hostPort: 8080, guestIp: "10.0.10.10", guestPort: 30080 },
];

for (const r of pfRules) {
  // Remove rule if exists to avoid error
  run(`VBoxManage natnetwork modify --netname dc-edge-net --port-forward-4 delete ${r.name}`);
  run(`VBoxManage natnetwork modify --netname dc-edge-net --port-forward-4 "${r.name}:${r.proto}:127.0.0.1:${r.hostPort}:${r.guestIp}:${r.guestPort}"`);
  console.log(`  + Port Forward [${r.name}]: host 127.0.0.1:${r.hostPort} -> ${r.guestIp}:${r.guestPort}`);
}

// 3. Start NAT Network
run("VBoxManage natnetwork start --netname dc-edge-net");
console.log("✓ Network 'dc-edge-net' is active and running.");
