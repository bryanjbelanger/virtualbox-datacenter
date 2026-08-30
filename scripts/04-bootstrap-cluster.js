#!/usr/bin/env node
import { execSync } from "child_process";
import fs from "fs";
import path from "path";

function run(cmd) {
  try {
    return execSync(cmd, { encoding: "utf-8" }).trim();
  } catch (err) {
    return err.stdout || err.stderr || err.message;
  }
}

const TALOS_HELPER = path.join(process.cwd(), "node_modules", "@bryanjbelanger", "talos-skills", "scripts", "talosctl-helper.js");
const CONFIG_DIR = path.join(process.cwd(), "talos-config");

console.log("=== 4. Bootstrapping Talos Kubernetes Cluster ===");

fs.mkdirSync(CONFIG_DIR, { recursive: true });

// 1. Generate Config
if (!fs.existsSync(path.join(CONFIG_DIR, "controlplane.yaml"))) {
  console.log("Generating Talos machine configurations...");
  run(`node "${TALOS_HELPER}" gen config "vbox-dc" "https://10.0.10.10:6443" --output-dir "${CONFIG_DIR}"`);
} else {
  console.log("Machine configurations already generated.");
}

// 2. Apply Config
console.log("Applying machine configuration to Control Plane (10.0.10.10)...");
run(`node "${TALOS_HELPER}" apply-config --insecure --nodes 10.0.10.10 --file "${CONFIG_DIR}/controlplane.yaml"`);

// 3. Configure talosconfig
console.log("Configuring local talosctl client context...");
run(`node "${TALOS_HELPER}" config merge "${CONFIG_DIR}/talosconfig"`);
run(`node "${TALOS_HELPER}" config endpoint 10.0.10.10`);
run(`node "${TALOS_HELPER}" config node 10.0.10.10`);

// 4. Bootstrap etcd
console.log("Bootstrapping etcd cluster...");
const bootstrapResult = run(`node "${TALOS_HELPER}" bootstrap --nodes 10.0.10.10`);
console.log(bootstrapResult);

// 5. Fetch Kubeconfig
console.log("Fetching Kubernetes kubeconfig...");
run(`node "${TALOS_HELPER}" kubeconfig . --nodes 10.0.10.10`);
console.log("✓ Kubeconfig saved to ./kubeconfig");

console.log("✓ Data Center Talos Kubernetes Cluster Bootstrap Complete!");
