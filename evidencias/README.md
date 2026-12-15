# Evidencias y comprobaciones verificadas (UT1 · SAD)

Este archivo recoge la relación de capturas y salidas de comprobación verificadas en el documento de entrega de **José Vizuete** (`jose215` / `2asird`).

---

## Resumen de evidencias por práctica

| Práctica | Equipos / Entorno | Comprobación realizada | Estado |
| :--- | :--- | :--- | :---: |
| **P1 · Directivas Windows** | `172.26.22.130` y `172.26.50.215` (`asir.lan`) | `net accounts`, `secedit /export` (`PasswordComplexity = 1`), `auditpol`, rechazo `New-LocalUser` (`InvalidPasswordException`), eventos `4625` (desde `pc215` / `172.26.18.189`) y `4624` (`21/10/2026 10:50:44`) | Verificado |
| **P2 · Política PAM Linux** | `jose215@debian215` (logs de `debian214`) | `journalctl \| grep -iE "authentication failure\|Failed password\|invalid user"` mostrando fallos de `gdm-password` y `sudo` para `alvaro214` | Verificado |
| **P5 · Anti-rootkit** | Ubuntu (`2asird`) | `rkhunter 1.4.6` (`184` buscados, `185` encontrados) con avisos en `/usr/bin/lwp-request`, `postfix`, `/dev/shm/*`, `/etc/.java` | Verificado |
| **P6 · Protección GRUB** | VM `Debian13 plantilla manolo clo` | Prompt de autenticación `Introduzca el nombre de usuario:` al intentar editar/acceder en GRUB | Verificado |
| **P8 · Backups con `tar`** | `2asird@pc215:~/lab` | `diff -r datos restore/datos` (`Sin diferencias`), `sha256sum -c SHA256SUMS` (`OK` en `full`, `inc1`, `inc2`) y `tree lab` (`5 directories, 11 files`) | Verificado |
| **P9 · Cifrado LUKS2 + LVM** | `root@debian13:~#` | `lsblk -f` mostrando `/dev/sdb1` (`crypto_LUKS 2`), `datos_cifrados` (`LVM2_member`), `vg_seguro-lv_proyectos` (`ext4`) montado en `/srv/proyectos` (`905,9M` libres) | Verificado |

---

## Detalle de comprobación principal · P9 (`lsblk -f`)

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
