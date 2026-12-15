# Evidencias P5 · Análisis anti-rootkit con `rkhunter`

Transcripción de la captura del informe generado por **Rootkit Hunter 1.4.6** en Ubuntu (Pág. 31).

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

### Análisis técnico de los avisos (*warnings*)

| Aviso | Interpretación |
| :--- | :--- |
| `/usr/bin/lwp-request` | Falso positivo habitual en Debian/Ubuntu: `lwp-request` es legítimamente un script en Perl del paquete `libwww-perl`. |
| `postfix` / `postdrop` en `passwd`/`group` | Cambio esperado si se instaló el agente de correo `postfix` después del último `--propupd`. |
| `/dev/shm/ecryptfs-2asird-Private` | Marcador legítimo de sesión cifrada con `eCryptfs` (relacionado con P3). |
| `/etc/.java`, `/etc/.resolv.conf.systemd-resolved.bak`, `/etc/.updated` | Ficheros/directorios ocultos legítimos de Java y `systemd`; pueden incluirse en la lista blanca de `/etc/rkhunter.conf` si se valida su origen. |
