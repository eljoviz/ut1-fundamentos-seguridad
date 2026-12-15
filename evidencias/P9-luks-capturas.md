# Evidencias P9 · Cifrado de volúmenes con LUKS2 + LVM

Transcripción exacta de la captura de verificación final en **`root@debian13:~#`** (Pág. 38).

```text
root@debian13:~# lsblk -f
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
root@debian13:~#
```

### Cadena de bloques verificada

| Capa | Dispositivo / Mapper | Formato / Versión | UUID | Punto de montaje |
| :--- | :--- | :--- | :--- | :--- |
| **1. Partición física** | `/dev/sdb1` | `crypto_LUKS` (`2`) | `dc013e5f-6e15-4f86-9eec-9abdb51111e3` | — |
| **2. Contenedor abierto (`dm-crypt`)** | `/dev/mapper/datos_cifrados` | `LVM2_member` (`LVM2 001`) | `E7wG2H-6WIE-KBPG-Q7jF-C3l6-93gh-cOM3ap` | — |
| **3. Volumen lógico (`LVM`)** | `/dev/mapper/vg_seguro-lv_proyectos` | `ext4` (`1.0`) | `402c2384-eaee-4fdb-8715-f0348b3c83de` | `/srv/proyectos` (`905,9M` libres, `0%` uso) |
