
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

