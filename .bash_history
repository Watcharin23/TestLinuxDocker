curl -L -o /home/CentOS10-arm.iso https://mirror.stream.centos.org/10-stream/BaseOS/aarch64/iso/CentOS-Stream-10-latest-aarch64-boot.iso
dnf module install virt -y
dnf install virt-install virt-viewer -y
systemctl enable --now libvirtd
virt-install --name demo-CentOS10-Mac --memory 1536 --vcpus 1 --disk size=20 --network bridge=virbr0 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --graphics none --extra-args='console=ttyAMA0' --cpu host
dnf install qemu-kvm libvirt libvirt-daemon-config-network -y
systemctl enable --now libvirtd
systemctl status libvirtd
virt-install --name demo-CentOS10-Mac --memory 1536 --vcpus 1 --disk size=20 --network bridge=virbr0 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --graphics none --extra-args='console=ttyAMA0' --cpu host
virt-install --name demo-CentOS10-Mac-Fix --memory 2048 --vcpus 1 --disk size=20 --network bridge=virbr0 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --graphics none --extra-args='console=ttyAMA0' --cpu host-passthrough
virt-install --name demo-CentOS10-M4 --virt-type qemu --memory 3072 --vcpus 1 --disk size=20 --network bridge=virbr0 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --graphics none --extra-args='console=ttyAMA0' --cpu cortex-a57
virsh destroy centos10-vm
virsh undefine centos10-vm --remove-all-storage
virsh destroy centos10-vm
virsh undefine centos10-vm --remove-all-storage
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh undefine centos10-vm --remove-all-storage
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh destroy centos10-vm
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh undefine centos10-vm --remove-all-storage
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh destroy centos10-vm
virsh undefine centos10-vm --remove-all-storage
virsh undefine centos10-vm --remove-all-storage --nvram
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh undefine centos10-vm --remove-all-storage --nvram
virsh undefine centos10-vm --remove-all-storage
virsh destroy centos10-vm
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
curl -L -o /home/CentOS10-arm.iso https://mirror.stream.centos.org/10-stream/BaseOS/aarch64/iso/CentOS-Stream-10-latest-aarch64-boot.iso
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh destroy centos10-vm
virsh undefine centos10-vm --remove-all-storage --nvram
virt-install --name centos10-vm --ram 1536 --vcpus 2 --disk path=/var/lib/libvirt/images/centos10-vm.qcow2,size=10 --os-variant centos-stream9 --location /home/CentOS10-arm.iso --network bridge=virbr0 --graphics none --extra-args 'console=ttyAMA0 inst.text'
virsh list --all
virsh undefine demo-CentOS10-M4 --remove-all-storage --nvram
virsh list --all
virsh console centos10-vm
virsh destroy centos10
virsh undefine centos10 --remove-all-storage
virsh list --all
virsh undefine centos10-vm  --remove-all-storage
virsh list --all
virsh destroy centos10-vm
virsh list --all
virsh undefine centos10-vm --remove-all-storage
virsh undefine centos10-vm --remove-all-storage --nvram
virsh list --all
find / -name "*.iso" 2>/dev/null
virt-install --name centos10-vm --memory 4096 --vcpus 2 --disk size=20 --os-variant centos-stream9 --cdrom /home/CentOS10-arm.iso --network network=default --graphics vnc,listen=0.0.0.0 --noautoconsole --boot uefi
virsh list --all
virsh destroy centos10-vm
virsh undefine centos10-vm --remove-all-storage --nvram
virt-install --name centos-stream9-arm --memory 4096 --vcpus 2 --arch aarch64 --machine virt --disk path=/var/lib/libvirt/images/centos-stream9.qcow2,size=20 --os-variant centos-stream9 --cdrom /home/CentOS-Stream-9-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
virsh list --all
virt-install --name centos-stream9-arm --memory 4096 --vcpus 2 --arch aarch64 --machine virt --disk path=/var/lib/libvirt/images/centos-stream9.qcow2,size=20 --os-variant centos-stream9 --cdrom /home/CentOS-Stream-9-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
virt-install --name centos-stream10-arm --memory 4096 --vcpus 2 --arch aarch64 --machine virt --disk path=/var/lib/libvirt/images/centos-stream10.qcow2,size=20 --os-variant centos-stream10 --cdrom /home/CentOS10-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
virt-install --name demo-CentOS10 --arch aarch64 --machine virt --cpu host --memory 2048 --vcpus 2 --disk size=20 --network default --cdrom /path/to/CentOS-Stream-10-latest-aarch64-dvd1.iso --graphics none --boot uefi --extra-args='console=ttyAMA0,115200n8 serial'
virt-install --name demo-CentOS10 --arch aarch64 --machine virt --cpu host --memory 2048 --vcpus 2 --disk size=20 --network default --cdrom /home/CentOS-Stream-10-latest-aarch64-dvd1.iso --graphics none --boot uefi --extra-args='console=ttyAMA0,115200n8 serial'
virt-install --name demo-centos-stream10 --memory 2048 --vcpus 2 --arch aarch64 --machine virt --cpu host --disk path=$HOME/VMs/centos-stream10.qcow2,size=20 --os-variant centos-stream10 --cdrom $HOME/CentOS10-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
virt-install --name demo-centos-stream10 --memory 2048 --vcpus 2 --arch aarch64 --machine virt --cpu host --disk path=/var/lib/libvirt/images/centos-stream10.qcow2,size=20 --os-variant centos-stream10 --cdrom /home/james/CentOS10-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
find / -name "*.iso" 2>/dev/null
virt-install --name demo-centos-stream10 --memory 2048 --vcpus 2 --arch aarch64 --machine virt --cpu host --disk path=/var/lib/libvirt/images/centos-stream10.qcow2,size=20 --os-variant centos-stream10 --cdrom /home/CentOS10-arm.iso --network network=default --graphics vnc,listen=127.0.0.1 --noautoconsole
virt-install --name demo-CentOS10 --arch aarch64 --machine virt --cpu host --memory 2048 --vcpus 2 --disk size=20 --network default --location /home/CentOS-Stream-10-latest-aarch64-dvd1.iso --graphics none --boot uefi --extra-args='console=ttyAMA0,115200n8 serial'
virsh list --all
virsh destroy centos-stream10-arm
virsh undefine centos-stream10-arm --remove-all-storage
virsh list --all
virsh undefine centos-stream10-arm --remove-all-storage
virsh list --all
virsh undefine centos-stream10-arm --remove-all-storage
virsh undefine centos10-vm --remove-all-storage --nvram
virsh list --all
virsh undefine centos-stream10-arm --remove-all-storage --nvram
virsh list --all
ssh -L 9090:127.0.0.1:9090 watcharin@192.168.64.6
ssh -L 9091:127.0.0.1:9090 watcharin@192.168.64.6
