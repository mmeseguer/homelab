output "talos_nodes" {
    description = "The list of Talos nodes created."

    value = {
        for name, vm in proxmox_virtual_environment_vm.talos_nodes : name => {
            vm_id      = vm.vm_id
            cpu_cores  = local.talos_nodes[name].cpu_cores 
            memory_mb  = local.talos_nodes[name].memory_mb
            ip_address = split("/", local.talos_nodes[name].ip_address)[0]
        }
    }
}