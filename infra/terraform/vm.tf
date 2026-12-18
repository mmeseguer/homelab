resource "proxmox_virtual_environment_vm" "talos_nodes" {
  for_each    = local.talos_nodes

  name        = each.key
  vm_id       = each.value.vm_id
  node_name   = var.proxmox_node_name

  clone {
    vm_id = var.talos_template_vm_id
  }

  agent {
    enabled = true
  }

  cpu {
    cores = each.value.cpu_cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = each.value.memory_mb
  }

  disk {
    datastore_id = var.proxmox_vm_datastore
    interface   = "scsi0"
    size        = each.value.disk_size_gb
  }

  initialization {
    ip_config {
      ipv4 {
        address = each.value.ip_address
        gateway = "${var.network_prefix}.${var.network_gateway_ip_suffix}"
      }
    }
  }
}