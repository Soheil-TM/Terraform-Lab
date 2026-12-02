
terraform {
  required_version = ">= 1.12.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.123.1"
    }
  }
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint

  # Lab only: Proxmox uses a self-signed certificate
  insecure = true
}

resource "proxmox_virtual_environment_vm" "vm01" {
  name      = "terraform-vm01"
  node_name = "pve"
  vm_id     = 100

  pool_id = "terraform-lab"

  cpu {
    cores = 1
  }

  memory {
    dedicated = 512
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 8
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }
}

