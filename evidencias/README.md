# Evidencias y comprobaciones verificadas (UT1 · SAD)

Registro completo y transcripción literal de todas las capturas de laboratorio incluidas en la entrega de **José Vizuete** (`jose215` / `2asird`).

---

## Índice de capturas transcritas

| Práctica | Equipos / Entorno | Comprobación realizada | Documento detallado |
| :--- | :--- | :--- | :--- |
| **P1 · Directivas Windows** | `172.26.22.130` y `172.26.50.215` (`asir.lan`) | `ipconfig`, `net accounts`, `secedit`, `auditpol`, rechazo `New-LocalUser` y eventos `4625` / `4624` (5 capturas) | [P1-windows-capturas.md](P1-windows-capturas.md) |
| **P2 · Política PAM Linux** | `jose215@debian215` (logs `debian214`) | `journalctl` filtrando fallos PAM en `gdm-password` y `sudo` | [P2-pam-capturas.md](P2-pam-capturas.md) |
| **P5 · Anti-rootkit** | Ubuntu (`2asird`) | Informe `rkhunter 1.4.6` (`184` buscados / `185` encontrados) + análisis de avisos | [P5-rkhunter-capturas.md](P5-rkhunter-capturas.md) |
| **P6 · Protección GRUB** | VM `Debian13 plantilla manolo clo` | Solicitud de usuario/contraseña PBKDF2 en arranque de GRUB | [P6-grub-capturas.md](P6-grub-capturas.md) |
| **P8 · Backups con `tar`** | `2asird@pc215:~/lab` | Sesión completa: `full` + `inc1` + `inc2`, `diff -r`, `sha256sum -c` y `tree lab` | [P8-tar-capturas.md](P8-tar-capturas.md) |
| **P9 · Cifrado LUKS2 + LVM** | `root@debian13:~#` | `lsblk -f` completo con `/dev/sdb1` (`crypto_LUKS 2`) → `datos_cifrados` (`LVM2_member`) → `/srv/proyectos` | [P9-luks-capturas.md](P9-luks-capturas.md) |
