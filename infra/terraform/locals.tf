locals {
    talos_nodes = {
        "talos-cp-01" = {
            vm_id           = 101
            cpu_cores       = 2
            memory_mb       = 4 * 1024
            disk_size_gb    = 32
            ip_address      = "${var.network_prefix}.210/${var.network_mask}"
        }
        "talos-worker-01" = {
            vm_id           = 102
            cpu_cores       = 2
            memory_mb       = 8 * 1024
            disk_size_gb    = 32
            ip_address      = "${var.network_prefix}.211/${var.network_mask}"
        }
        "talos-worker-02" = {
            vm_id           = 103
            cpu_cores       = 2
            memory_mb       = 8 * 1024
            disk_size_gb    = 32
            ip_address      = "${var.network_prefix}.212/${var.network_mask}"
        }
    }
}