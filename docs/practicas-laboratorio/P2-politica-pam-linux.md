# P2 · Política de contraseñas en Linux con PAM (CE e)

- **Entorno verificado en capturas:** `jose215@debian215` (Debian/Ubuntu).
- **Componentes:** `pam_pwquality`, `login.defs` / `chage`, `pam_faillock`.

---

## 1. Complejidad (`pwquality`)

```bash
sudo apt update && sudo apt install libpam-pwquality
```

Configuración en `/etc/security/pwquality.conf` (plantilla en [config/p2-pwquality.conf](../../config/p2-pwquality.conf)):

```ini
minlen = 8         # longitud mínima
minclass = 3       # al menos 3 clases (mayús, minús, dígitos, otros)
usercheck = 1      # rechaza contraseñas que contengan el nombre de usuario
maxrepeat = 3      # evita repeticiones tipo 'aaaa'
difok = 3          # n.º mínimo de caracteres distintos respecto a la anterior
enforce_for_root   # aplica también a root
```

Línea equivalente en `/etc/pam.d/common-password`:

```text
password requisite pam_pwquality.so retry=3 minlen=8 minclass=3 usercheck=1 enforce_for_root
```

---

## 2. Caducidad mensual (`login.defs` / `chage`)

- Para nuevos usuarios en `/etc/login.defs`:
  ```text
  PASS_MAX_DAYS 30
  ```
- Para usuarios existentes y comprobación:
  ```bash
  sudo chage -M 30 usuario
  chage -l usuario
  ```

---

## 3. Bloqueo tras 3 intentos, 15 min (`faillock`)

Configuración en `/etc/security/faillock.conf` (plantilla en [config/p2-faillock.conf](../../config/p2-faillock.conf)):

```ini
deny = 3
unlock_time = 900  # 15 min = 900 s
```

En `/etc/pam.d/common-auth`:

```text
auth required pam_faillock.so preauth silent deny=3 unlock_time=900
auth [default=die] pam_faillock.so authfail deny=3 unlock_time=900
account required pam_faillock.so
```

Comprobación y desbloqueo manual:

```bash
faillock --user usuario
sudo faillock --user usuario --reset
```

---

## 4. Monitorización de accesos (comprobación en captura)

```bash
sudo journalctl | grep -iE "authentication failure|Failed password|invalid user"
# Salida observada en debian215:
# sep 30 14:05:44 debian214 gdm-password][1358]: pam_unix(gdm-password:auth): authentication failure; logname= uid=0 euid=0 tty=/dev/tty1 ruser= rhost= user=alvaro214
# sep 30 14:07:16 debian214 sudo[2490]: pam_unix(sudo:auth): authentication failure; logname=alvaro214 uid=1000 euid=0 tty=/dev/pts/0 ruser=alvaro214 rhost= user=alvaro214
# sep 30 14:31:26 debian214 gdm-password][1351]: pam_unix(gdm-password:auth): authentication failure; ... user=alvaro214
```

También se puede consultar `/var/log/auth.log` o `lastb`.

Ver script de referencia en [scripts/P2-pam-pwquality-faillock.sh](../../scripts/P2-pam-pwquality-faillock.sh).
