# P9 · Cifrado de volúmenes con LUKS2 + LVM (CE g)

- **Entorno verificado en captura:** `root@debian13:~#` (Debian 13, disco secundario `/dev/sdb` con partición `/dev/sdb1`)
- **Criterio cubierto:** `CE g` — Aplicar técnicas criptográficas en almacenamiento (cifrado en reposo).

---

## 0. Fundamentos de la arquitectura

| Pieza | Dónde vive | Qué hace |
| :--- | :--- | :--- |
| **dm-crypt** | Kernel (*device mapper*) | Cifra y descifra sectores al vuelo. No guarda metadatos en disco. |
| **LUKS** | Formato en disco | Cabecera estándar (`LUKS2`) que guarda los parámetros criptográficos, los *keyslots* y la clave maestra cifrada. |
| **cryptsetup** | Espacio de usuario | Lee la cabecera LUKS, desbloquea la clave maestra y configura `dm-crypt`. |

```mermaid
flowchart TD
    A["Disco físico /dev/sdb1<br/>(Cabecera LUKS2 + datos cifrados)"] -->|"cryptsetup open<br/>(Passphrase o Keyfile)"| B["dm-crypt (Kernel)<br/>/dev/mapper/datos_cifrados"]
    B -->|"pvcreate / vgcreate"| C["LVM2 Volume Group<br/>vg_seguro"]
    C -->|"lvcreate -L 1G"| D["Logical Volume<br/>/dev/vg_seguro/lv_proyectos"]
    D -->|"mkfs.ext4 + mount"| E["Sistema de archivos ext4<br/>/srv/proyectos"]
```

---

## 1. Crear el contenedor cifrado y leer la cabecera

```bash
# Particionar el disco secundario con tabla GPT
sudo parted -s /dev/sdb mklabel gpt mkpart datos 1MiB 100%

# Formatear la partición con LUKS2 (solicitará passphrase inicial en slot 0)
sudo cryptsetup luksFormat --type luks2 /dev/sdb1

# Inspeccionar la cabecera LUKS2 (algoritmo, keyslots, UUID)
sudo cryptsetup luksDump /dev/sdb1

# Abrir el contenedor cifrado -> crea /dev/mapper/datos_cifrados
sudo cryptsetup open /dev/sdb1 datos_cifrados
```

---

## 2. Pila LVM y sistema de archivos sobre el volumen cifrado

```bash
# Crear Physical Volume, Volume Group y Logical Volume
sudo pvcreate /dev/mapper/datos_cifrados
sudo vgcreate vg_seguro /dev/mapper/datos_cifrados
sudo lvcreate -L 1G -n lv_proyectos vg_seguro

# Formatear en ext4 y montar
sudo mkfs.ext4 /dev/vg_seguro/lv_proyectos
sudo mkdir -p /srv/proyectos
sudo mount /dev/vg_seguro/lv_proyectos /srv/proyectos
```

---

## 3. Gestión de claves (*keyslots*) y respaldo de cabecera

### Añadir Passphrase B (slot 1)
```bash
sudo cryptsetup luksAddKey /dev/sdb1
```

### Añadir Keyfile (slot 2)
```bash
sudo install -d -m 700 /etc/cryptsetup-keys.d
sudo dd if=/dev/urandom of=/etc/cryptsetup-keys.d/datos_cifrados.key bs=64 count=1
sudo chmod 400 /etc/cryptsetup-keys.d/datos_cifrados.key
sudo cryptsetup luksAddKey /dev/sdb1 /etc/cryptsetup-keys.d/datos_cifrados.key
```

### Copia de seguridad de la cabecera LUKS
> [!CAUTION]
> Si la cabecera LUKS se corrompe sin copia de seguridad, los datos cifrados son irrecuperables.

```bash
sudo cryptsetup luksHeaderBackup /dev/sdb1 --header-backup-file /root/sdb1-cabecera.img
```

---

## 4. Arranque y desbloqueo automático (`crypttab` y `fstab`)

- **`/etc/crypttab`** (ver plantilla [config/p9-crypttab.example](../../config/p9-crypttab.example)):
  ```text
  datos_cifrados UUID=<uuid_de_sdb1> /etc/cryptsetup-keys.d/datos_cifrados.key luks,nofail
  ```
- **`/etc/fstab`** (ver plantilla [config/p9-fstab.example](../../config/p9-fstab.example)):
  ```text
  /dev/mapper/vg_seguro-lv_proyectos /srv/proyectos ext4 defaults,nofail 0 2
  ```

---

## 5. Comprobación verificada (`lsblk -f`)

Salida observada en la captura de `root@debian13:~#`:

```text
NAME                         FSTYPE      FSVER    LABEL UUID                                   FSAVAIL FSUSE% MOUNTPOINTS
sda
├─sda1                       ext4        1.0            0a4adf08-0874-4aa5-a103-fac40625a9b3      5,7G    17% /
├─sda2
├─sda5                       swap        1              7a669b9b-b9be-46b9-9e51-8369d7a6203a                  [SWAP]
└─sda6                       ext4        1.0            219a9a3c-4579-4d13-8a17-3f2e9e782e09     10,5G     0% /home
sdb
└─sdb1                       crypto_LUKS 2              dc013e5f-6e15-4f86-9eec-9abdb51111e3
  └─datos_cifrados           LVM2_member LVM2 001       E7wG2H-6WIE-KBPG-Q7jF-C3l6-93gh-cOM3ap
    └─vg_seguro-lv_proyectos ext4        1.0            402c2384-eaee-4fdb-8715-f0348b3c83de    905,9M     0% /srv/proyectos
sr0
```

Verificación de la pila completa (captura completa documentada en [evidencias/P9-luks-capturas.md](../../evidencias/P9-luks-capturas.md)):
1. `/dev/sdb1` tiene formato `crypto_LUKS` versión `2` (UUID `dc013e5f-6e15-4f86-9eec-9abdb51111e3`).
2. El mapeo `datos_cifrados` actúa como `LVM2_member` (`LVM2 001`).
3. El volumen lógico `vg_seguro-lv_proyectos` tiene sistema de archivos `ext4` montado en `/srv/proyectos` (`905,9M` disponibles).

---

## 6. Operaciones avanzadas: revocación de claves y recuperación de cabecera

- **Consultar slots ocupados y parámetros criptográficos:**
  ```bash
  sudo cryptsetup luksDump /dev/sdb1
  ```
- **Revocar una passphrase o keyfile comprometido (por número de slot):**
  ```bash
  sudo cryptsetup luksKillSlot /dev/sdb1 1
  ```
- **Restaurar una cabecera LUKS dañada desde la copia de seguridad:**
  ```bash
  sudo cryptsetup luksHeaderRestore /dev/sdb1 --header-backup-file /root/sdb1-cabecera.img
  ```
- **Desmontar y cerrar el contenedor de forma segura:**
  ```bash
  sudo umount /srv/proyectos
  sudo vgchange -an vg_seguro
  sudo cryptsetup close datos_cifrados
  ```

---

## 7. Cuestiones técnicas clave (C6, C9 y C10)

- **¿Por qué cambiar una passphrase en LUKS no re-cifra todo el disco?**  
  Porque la clave maestra (*Master Key*) que cifra los sectores es única y aleatoria; los *keyslots* solo almacenan copias de esa clave maestra cifradas con cada passphrase o keyfile. Añadir, cambiar o revocar un slot solo modifica esa entrada de la cabecera.
- **¿Qué ocurre si se pierde o corrompe la cabecera LUKS sin copia de seguridad?**  
  La clave maestra se pierde de forma irreversible y todos los datos cifrados del volumen quedan irrecuperables, aunque se conozca la passphrase original.
- **¿Por qué combinar `LUKS2` con `LVM` en lugar de cifrar cada partición por separado?**  
  Con un único contenedor LUKS sobre el que se crea LVM (`PV → VG → LV`), basta desbloquear una sola vez el volumen para disponer de múltiples volúmenes lógicos redimensionables, *snapshots* y gestión flexible del espacio.
- **¿Qué riesgo tiene almacenar el *keyfile* en `/etc/cryptsetup-keys.d/` en un sistema sin cifrar `/`?**  
  Si la partición raíz (`/`) no está cifrada, alguien con acceso físico al disco podría leer el *keyfile*. Por ello, en producción el *keyfile* debe protegerse cifrando también `/` (con TPM2/NBDE o passphrase al arranque) o guardarse en un dispositivo externo.

---

## Rúbrica de evaluación P9

| Criterio | Peso |
| :--- | :---: |
| Volumen creado, pila correcta y verificada (partes 1 y 2) | 25 % |
| Gestión de credenciales y recuperación de cabecera (parte 3) | 25 % |
| Arranque con passphrase y con keyfile funcionando (parte 4) | 20 % |
| Cuestiones, con especial peso de C6, C9 y C10 | 30 % |

Ver script reproducible en [scripts/P9-luks-lvm-setup.sh](../../scripts/P9-luks-lvm-setup.sh).
