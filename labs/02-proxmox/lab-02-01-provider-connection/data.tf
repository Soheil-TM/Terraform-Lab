data "proxmox_virtual_environment_nodes" "available" {}

output "proxmox_nodes" {
  description = "Available Proxmox nodes"
  value       = data.proxmox_virtual_environment_nodes.available.names
}
