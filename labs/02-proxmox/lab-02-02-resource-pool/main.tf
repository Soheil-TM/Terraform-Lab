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
  insecure = true
}

resource "proxmox_virtual_environment_pool" "lab_pool" {
  pool_id = "terraform-lab"
  comment = "Managed by Terraform - Lab 02-02"
}
