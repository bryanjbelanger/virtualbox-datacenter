#!/usr/bin/env node
import { execSync } from "child_process";
import fs from "fs";
import path from "path";

const TALOS_VERSION = "v1.9.4";
const ISO_NAME = `talos-${TALOS_VERSION}-nocloud-amd64.iso`;
const CACHE_DIR = path.join(process.cwd(), "cache");
const ISO_PATH = path.join(CACHE_DIR, ISO_NAME);

function run(cmd) {
  try {
    return execSync(cmd, { encoding: "utf-8" }).trim();
  } catch (err) {
    return err.stdout || err.stderr || err.message;
  }
}

console.log("=== 3. Provisioning Talos Linux Kubernetes Nodes ===");

fs.mkdirSync(CACHE_DIR, { recursive: true });

// 1. Download Talos ISO if missing
if (!fs.existsSync(ISO_PATH)) {
  const downloadUrl = `https://factory.talos.dev/image/787b727d0f9839352e825a0710ecf79247656eb28114389fb7306e00f913d8a5/${TALOS_VERSION}/nocloud-amd64.iso`;
  console.log(`Downloading Talos ISO (${TALOS_VERSION})...`);
  run(`curl -L -o "${ISO_PATH}" "${downloadUrl}"`);
} else {
  console.log(`Talos ISO found at ${ISO_PATH}`);
}

const nodeSpecs = [
  { name: "talos-cp-1", cpus: 2, ram: 2048, diskGb: 20, nic1Type: "natnetwork", nic1Net: "dc-edge-net", nic2Type: "intnet", nic2Net: "dc-cluster-net" },
  { name: "talos-worker-1", cpus: 2, ram: 3072, diskGb: 30, nic1Type: "intnet", nic1Net: "dc-cluster-net" }
];

const existingVms = run("VBoxManage list vms");

for (const node of nodeSpecs) {
  if (!existingVms.includes(`"${node.name}"`)) {
    console.log(`Creating VM '${node.name}'...`);
    run(`VBoxManage createvm --name "${node.name}" --ostype "Linux_64" --register`);
    run(`VBoxManage modifyvm "${node.name}" --cpus ${node.cpus} --memory ${node.ram} --vram 16 --graphicscontroller vmsvga`);

    // Storage controller
    const vdiPath = path.join(process.cwd(), "cache", `${node.name}.vdi`);
    if (!fs.existsSync(vdiPath)) {
      run(`VBoxManage createmedium disk --filename "${vdiPath}" --size ${node.diskGb * 1024} --format VDI`);
    }

    run(`VBoxManage storagectl "${node.name}" --name "SATA Controller" --add sata --controller IntelAhci`);
    run(`VBoxManage storageattach "${node.name}" --storagectl "SATA Controller" --port 0 --device 0 --type hdd --medium "${vdiPath}"`);

    // Attach ISO
    run(`VBoxManage storageattach "${node.name}" --storagectl "SATA Controller" --port 1 --device 0 --type dvddrive --medium "${ISO_PATH}"`);

    // Network NIC 1
    run(`VBoxManage modifyvm "${node.name}" --nic1 ${node.nic1Type} --${node.nic1Type}1 "${node.nic1Net}"`);
    if (node.nic2Type) {
      run(`VBoxManage modifyvm "${node.name}" --nic2 ${node.nic2Type} --${node.nic2Type}2 "${node.nic2Net}"`);
    }

    console.log(`✓ '${node.name}' created.`);
  } else {
    console.log(`VM '${node.name}' already registered.`);
  }

  // Start VM
  const running = run("VBoxManage list runningvms");
  if (!running.includes(`"${node.name}"`)) {
    console.log(`Booting VM '${node.name}'...`);
    run(`VBoxManage startvm "${node.name}" --type headless`);
    console.log(`✓ '${node.name}' booted.`);
  } else {
    console.log(`✓ '${node.name}' is already running.`);
  }
}
