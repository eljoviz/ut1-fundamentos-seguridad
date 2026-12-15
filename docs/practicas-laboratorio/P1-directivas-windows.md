# P1 · Directivas de seguridad local en Windows (CE e)

- **Entorno verificado en capturas:** Windows Server (`172.26.22.130` y `172.26.50.215`, sufijo DNS `asir.lan`, origen de prueba `pc215` / `172.26.18.189`).
- **Herramientas:** `secpol.msc`, `net accounts`, `secedit`, `auditpol`, `eventvwr.msc`.

---

## 1. Directiva de contraseñas

| Requisito | Directiva | Valor |
| :--- | :--- | :--- |
| Longitud mínima 8 | Longitud mínima de la contraseña | `8` |
| 3 de 5 grupos + no contener nombre de cuenta | La contraseña debe cumplir los requisitos de complejidad | `Habilitada` (`PasswordComplexity = 1`) |
| Actualizar cada mes | Vigencia máxima de la contraseña | `30 días` |

> La directiva de complejidad de Windows exige caracteres de al menos 3 de 5 grupos (mayúsculas, minúsculas, dígitos, símbolos, otros Unicode) y no contener 3 o más caracteres consecutivos del nombre de cuenta.

---

## 2. Directiva de bloqueo de cuenta

| Requisito | Directiva | Valor |
| :--- | :--- | :--- |
| Bloquear a los 3 intentos | Umbral de bloqueo de la cuenta | `3 intentos` |
| Durante 15 min | Duración del bloqueo de cuenta | `15 min` |
| Ventana de conteo | Restablecer contador tras | `15 min` |

---

## 3. Comandos ejecutados y comprobaciones (según capturas)

```powershell
# Aplicación de política de contraseñas y bloqueo
net accounts /minpwlen:8 /maxpwage:30 /lockoutthreshold:3 /lockoutduration:15 /lockoutwindow:15
net accounts

# Verificación de complejidad exportando la directiva local
secedit /export /cfg "$env:TEMP\secpol.txt" | Out-Null
Select-String -Path "$env:TEMP\secpol.txt" -Pattern "PasswordComplexity"
# Resultado observado:
# C:\Users\ADMINI~1\AppData\Local\Temp\1\secpol.txt:7:PasswordComplexity = 1

# Habilitación de auditoría de inicios de sesión (aciertos y errores)
auditpol /set /subcategory:"Inicio de sesión" /success:enable /failure:enable
auditpol /get /subcategory:"Inicio de sesión"

# Prueba de rechazo por contraseña débil
$ClaveMala = ConvertTo-SecureString "12345" -AsPlainText -Force
New-LocalUser -Name "usuario_prueba" -Password $ClaveMala
# Excepción observada: Microsoft.PowerShell.Commands.InvalidPasswordException
```

---

## 4. Auditoría de accesos (Visor de eventos)

- **Evento `4625` (Error de inicio de sesión):** registrado para cuenta `Administrador` desde estación `pc215` (`172.26.18.189`), motivo *"Nombre de usuario desconocido o contraseña incorrecta"* (`Estado: 0xC000006D`, `Subestado: 0xC0000064`, proceso `NtLmSsp` / `NTLM`).
- **Evento `4624` (Inicio de sesión correcto):** registrado el `21/10/2026 10:50:44` (`Microsoft-Windows-Security-Auditing`, tipo de inicio de sesión `5`, proceso `C:\Windows\System32\services.exe`).

Ver script equivalente en [scripts/P1-windows-secpol.ps1](../../scripts/P1-windows-secpol.ps1) y detalle de evidencias en [evidencias/README.md](../../evidencias/README.md).
