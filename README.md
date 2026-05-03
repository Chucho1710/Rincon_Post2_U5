# Lab5-Alpine — Unidad 5: Emuladores y Virtualización
## Arquitectura de Computadores — Ingeniería de Sistemas 2026
## Estudiante: Juan Rincón

---

## Descripción de la VM creada

| Parámetro | Valor |
|-----------|-------|
| Nombre | Lab5-Alpine |
| Sistema Operativo | Alpine Linux 3.19 |
| RAM | 1024 MB (1 GB) |
| Disco | 10 GB (VDI, asignación dinámica) |
| CPUs | 1 |
| Hipervisor | Oracle VirtualBox 7.x |

---

## Checkpoint 1 — VM creada y configurada

Se creó la VM Lab5-Alpine en VirtualBox con los parámetros mínimos necesarios
para ejecutar Alpine Linux. Se adjuntó la ISO de Alpine Linux 3.19 como unidad
óptica y se configuró la red en modo NAT.

![CP1 - Configuración VM](capturas/Detalles_VM.PNG)

---

## Checkpoint 2 — Alpine Linux instalado y operativo

Se ejecutó el instalador setup-alpine dentro de la VM configurando hostname,
red, zona horaria (America/Bogota), servidor SSH y particionado del disco.
La VM arranca correctamente desde el disco duro y tiene acceso a internet via NAT.

![CP2 - Boot Alpine](capturas/VM_desde_HDD_y_comandos.PNG)

---

## Checkpoint 3 — Modos de red verificados

Se probaron y verificaron tres modos de red disponibles en VirtualBox:

| Modo | IP obtenida | Internet | Comunicación con anfitrión |
|------|------------|----------|---------------------------|
| NAT | 10.0.2.15 | ✅ Sí | ❌ No directa |
| Host-Only | 192.168.56.x | ❌ No | ✅ Sí |
| Bridge | IP del router local | ✅ Sí | ✅ Sí |

![CP3 - Red Host-Only](capturas/IP_modo_2_Host_Only.PNG)

---

## Checkpoint 4 — Snapshots creados y restauración verificada

Se crearon dos snapshots de la VM:

snap_base — Alpine Linux 3.19 recién instalado, sin modificaciones
snap_con_herramientas — Alpine con curl, wget, nano y htop instalados

Se restauró el snapshot base y se verificó que el software instalado
en el segundo snapshot ya no estaba disponible.

![CP4 - Snapshots](capturas/VBoxManage_snapshot_list.PNG)

---

## Checkpoint 5 — Exportación OVA y repositorio consolidado

Se exportó la VM en formato OVA (Open Virtualization Format), estándar
de la industria para distribución portable de máquinas virtuales.
El archivo .ova NO se incluye en el repositorio por su tamaño (1-3 GB).

![CP5 - Export OVA](capturas/Archivo_ova.PNG)

---

## Estructura del repositorio
Rincon_post2_u5/
├── README.md
├── capturas/
│   ├── Detalles_VM.PNG
│   ├── VM_desde_HDD_y_comandos.PNG
│   ├── IP_modo_2_Host_Only.PNG
│   ├── VBoxManage_snapshot_list.PNG
│   └── Archivo_ova.PNG
└── VBoxManage_commands.sh

---

## Conclusiones técnicas

### Diferencias entre modos de red
- **NAT**: Es el modo más sencillo. La VM accede a internet a través del
  anfitrión pero no es accesible directamente desde la red local ni desde
  el anfitrión. Ideal para uso general cuando solo se necesita salida a internet.

- **Host-Only**: Crea una red aislada entre la VM y el anfitrión únicamente.
  No hay acceso a internet pero permite comunicación directa entre ambos.
  Útil para laboratorios donde se necesita conectividad controlada.

- **Bridge**: La VM se conecta directamente a la red física del anfitrión
  obteniendo su propia IP del router. Es como si fuera un equipo más en la red.
  Ofrece máxima conectividad pero expone la VM a la red local.

### Uso de snapshots
Los snapshots son fundamentales en entornos de laboratorio ya que permiten
guardar el estado completo de la VM (RAM, disco, procesador) y restaurarlo
en cualquier momento. Esto permite experimentar con configuraciones del sistema
sin riesgo de dañar permanentemente el entorno de trabajo, ahorrando tiempo
al no tener que reinstalar el sistema operativo desde cero ante un error.

### OVF como estándar de portabilidad
El formato OVF/OVA permite distribuir VMs de forma portable entre distintas
plataformas de virtualización (VirtualBox, VMware, etc.), lo que facilita
tanto la entrega de evidencia de laboratorio como la distribución de
entornos preconfigurados.