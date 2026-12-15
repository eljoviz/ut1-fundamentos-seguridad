# Evidencias P2 · Política de contraseñas y monitorización PAM en Linux

Transcripción de la captura de comprobación de logs de autenticación mediante `journalctl` (Pág. 27).

```text
jose215@debian215:~$ sudo journalctl | grep -iE "authentication failure|Failed password|invalid user"
sep 30 14:05:44 debian214 gdm-password][1358]: pam_unix(gdm-password:auth): authentication failure; logname= uid=0 euid=0 tty=/dev/tty1 ruser= rhost= user=alvaro214
sep 30 14:07:16 debian214 sudo[2490]: pam_unix(sudo:auth): authentication failure; logname=alvaro214 uid=1000 euid=0 tty=/dev/pts/0 ruser=alvaro214 rhost= user=alvaro214
sep 30 14:31:26 debian214 gdm-password][1351]: pam_unix(gdm-password:auth): authentication failure; logname= uid=0 euid=0 tty=/dev/tty1 ruser= rhost= user=alvaro214
```

### Interpretación
- Se registran intentos fallidos tanto en inicio de sesión gráfico (`gdm-password` en `/dev/tty1`) como en elevación de privilegios (`sudo` en `/dev/pts/0`) para el usuario `alvaro214`.
- Estos eventos alimentan el contador de `pam_faillock` configurado con `deny=3` y `unlock_time=900`.
