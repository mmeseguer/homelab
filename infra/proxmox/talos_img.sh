# This script downloads the configured Talos nocloud image and creates a Proxmox template VM
# It is meant to be executed on the Proxmox host, and it requires internet access to download the image.

cd /tmp

# Download the latest Talos cloud image
img_name="nocloud-amd64.raw"
talos_version="v1.13.13"
schematic_id="ce4c980550dd2ab1b17bbf2b08801c7eb59418eafe8f279833297925d67c7515" # Obtained from Talos Image Factory (https://factory.talos.dev/)
wget https://factory.talos.dev/image/$schematic_id/$talos_version/$img_name.xz -O $img_name.xz
xz -d $img_name.xz
rm $img_name.xz

# Create a template VM for the Talos cloud image
vm_id=9000
name="talos-nocloud-template"
memory=4096
cores=2
datastore="local-lvm"

qm create $vm_id --name $name --memory $memory --cores $cores --cpu host --machine q35 --bios ovmf --balloon 0 --ostype l26 --scsihw virtio-scsi-pci --net0 virtio,bridge=vmbr0
qm set $vm_id --efidisk0 "$datastore:0,efitype=4m,pre-enrolled-keys=0"
qm set $vm_id --scsi0 "$datastore:0,import-from=/tmp/$img_name,discard=on"
qm resize $vm_id scsi0 32G
qm set $vm_id --boot order=scsi0

# Set as template
qm template $vm_id

# Clean up
rm /tmp/$img_name