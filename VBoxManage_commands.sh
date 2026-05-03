# Crear la VM
VBoxManage createvm --name "Lab5-Alpine" --ostype "Linux_64" --register

# Configurar memoria, CPU y red
VBoxManage modifyvm "Lab5-Alpine" --memory 1024 --vram 16 --cpus 1 --nic1 nat

# Crear disco virtual
VBoxManage createmedium disk --filename "Lab5-Alpine.vdi" --size 10240 --format VDI

# Agregar controlador SATA y adjuntar disco
VBoxManage storagectl "Lab5-Alpine" --name "SATA" --add sata
VBoxManage storageattach "Lab5-Alpine" --storagectl "SATA" --port 0 --device 0 --type hdd --medium "Lab5-Alpine.vdi"

# Agregar controlador IDE y adjuntar ISO
VBoxManage storagectl "Lab5-Alpine" --name "IDE" --add ide
VBoxManage storageattach "Lab5-Alpine" --storagectl "IDE" --port 0 --device 0 --type dvddrive --medium "alpine-standard-3.19.0-x86_64.iso"

# Apagar la VM
VBoxManage controlvm "Lab5-Alpine" poweroff

# Modo Host-Only
VBoxManage hostonlyif create
VBoxManage modifyvm "Lab5-Alpine" --nic1 hostonly --hostonlyadapter1 "VirtualBox Host-Only Ethernet Adapter"

# Modo NAT
VBoxManage modifyvm "Lab5-Alpine" --nic1 nat

# Modo Bridge
VBoxManage modifyvm "Lab5-Alpine" --nic1 bridged --bridgeadapter1 "Ethernet"

# Tomar snapshot base
VBoxManage snapshot "Lab5-Alpine" take "snap_base" --description "Alpine Linux 3.19 recién instalado, sin modificaciones"

# Tomar segundo snapshot
VBoxManage snapshot "Lab5-Alpine" take "snap_con_herramientas" --description "Alpine con curl, wget, nano y htop instalados"

# Ver lista de snapshots
VBoxManage snapshot "Lab5-Alpine" list

# Restaurar snapshot base
VBoxManage snapshot "Lab5-Alpine" restore "snap_base"

# Iniciar la VM
VBoxManage startvm "Lab5-Alpine" --type gui

# Exportar VM en formato OVA
VBoxManage export "Lab5-Alpine" --output "C:\Users\rinco\Desktop\Lab5-Alpine-export.ova" --manifest --options manifest