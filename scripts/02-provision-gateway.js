#!/usr/bin/env node
import { execSync } from "child_process";
import fs from "fs";

function run(cmd) {
  try {
    return execSync(cmd, { encoding: "utf-8" }).trim();
  } catch (err) {
    return err.stdout || err.stderr || err.message;
  }
}

const OVA_PATH = "/Users/bryanbelanger/Projects/cis-hardened-images/build/packer/cis-ubuntu2404-virtualbox-amd64.ova";
const VM_NAME = "dc-gateway";

console.log(`=== 2. Provisioning Hardened Gateway VM (${VM_NAME}) ===`);

if (!fs.existsSync(OVA_PATH)) {
  console.error(`Error: Hardened OVA not found at ${OVA_PATH}`);
  process.exit(1);
}

// Check if VM already exists
const vms = run("VBoxManage list vms");
if (vms.includes(`"${VM_NAME}"`)) {
  console.log(`VM '${VM_NAME}' already registered.`);
} else {
  console.log(`Importing OVA '${OVA_PATH}' as '${VM_NAME}'...`);
  run(`VBoxManage import "${OVA_PATH}" --vsys 0 --vmname "${VM_NAME}"`);

  console.log(`Configuring network interfaces for '${VM_NAME}'...`);
  // NIC 1: Edge NAT Network
  run(`VBoxManage modifyvm "${VM_NAME}" --nic1 natnetwork --natnetwork1 "dc-edge-net"`);
  // NIC 2: Private Cluster Internal Net
  run(`VBoxManage modifyvm "${VM_NAME}" --nic2 intnet --intnet2 "dc-cluster-net"`);
  // Specs: 1 CPU, 1024MB RAM
  run(`VBoxManage modifyvm "${VM_NAME}" --cpus 1 --memory 1024`);
  console.log(`✓ '${VM_NAME}' provisioned successfully.`);
}

// Check running state
const running = run("VBoxManage list runningvms");
if (!running.includes(`"${VM_NAME}"`)) {
  console.log(`Starting VM '${VM_NAME}'...`);
  run(`VBoxManage startvm "${VM_NAME}" --type headless`);
  console.log(`✓ '${VM_NAME}' is now running.`);
} else {
  console.log(`✓ '${VM_NAME}' is already running.`);
}
