# P5 · Integridad y anti-rootkit: SFC, DISM y rkhunter (CE a)

## 1. ¿Qué es y cómo funciona un Rootkit?

Conjunto de herramientas maliciosas diseñadas para obtener y mantener acceso privilegiado (`root`/`administrador`) ocultando su presencia y manipulando lo que el SO ve:

- **Espacio de usuario (*userland*):** sustituye o parchea binarios y bibliotecas (`ls`, `ps`, `netstat`). Es el más sencillo de detectar.
- **Nivel de núcleo (*kernel*):** se carga como módulo/driver y modifica estructuras internas del kernel.
- **Bootkit / firmware:** se aloja antes del SO (MBR/VBR, UEFI) y persiste tras reinstalar el SO.

## 2. Software libre para combatir rootkits

| Herramienta | Plataforma | Proyecto oficial | Licencia |
| :--- | :--- | :--- | :--- |
| **rkhunter** | Linux/UNIX | `rkhunter.sourceforge.net` | GPL |
| **chkrootkit** | Linux/UNIX | `chkrootkit.org` | BSD |
| **Lynis** | Linux/UNIX | `cisofy.com/lynis` | GPL |
| **ClamAV** | Multi | `clamav.net` | GPL |
| **GMER** (gratuito) | Windows | `gmer.net` | Freeware |

---

## 3. Práctica SFC y DISM en Windows

```cmd
net stop TrustedInstaller
del "%WinDir%\Logs\CBS\CBS.log"
sfc /scannow
findstr /c:"[SR]" "%WinDir%\Logs\CBS\CBS.log" > "%USERPROFILE%\Desktop\sfc_detalles.txt"
```

Reparación previa del almacén de componentes (`WinSxS`) con DISM si SFC no puede reparar algún archivo:

```cmd
DISM /Online /Cleanup-Image /CheckHealth
DISM /Online /Cleanup-Image /ScanHealth
DISM /Online /Cleanup-Image /RestoreHealth
sfc /scannow
```

---

## 4. Práctica `rkhunter` en Ubuntu / Linux

```bash
sudo apt update && sudo apt install rkhunter
sudo rkhunter --update
sudo rkhunter --propupd
sudo rkhunter --check --sk --report-warnings-only --logfile "$HOME/informe_rkhunter.log"
```

### Salida verificada en captura (`Rootkit Hunter version 1.4.6`)

```text
[ Rootkit Hunter version 1.4.6 ]
File updated: searched for 184 files, found 185
Warning: The command '/usr/bin/lwp-request' has been replaced by a script: /usr/bin/lwp-request: Perl script text executable
Warning: User 'postfix' has been added to the passwd file.
Warning: Group 'postfix' has been added to the group file.
Warning: Changes found in the group file for group 'postdrop':
Warning: Suspicious file types found in /dev:
         /dev/shm/lttng-ust-wait-8-1004: data
         /dev/shm/ecryptfs-2asird-Private: ASCII text
Warning: Hidden directory found: /etc/.java
Warning: Hidden file found: /etc/.resolv.conf.systemd-resolved.bak: ASCII text
Warning: Hidden file found: /etc/.updated: ASCII text
```

> **Entregables:** `sfc_detalles.txt` e `informe_rkhunter.log`.
