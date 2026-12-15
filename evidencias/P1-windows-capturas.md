# Evidencias P1 · Directivas de seguridad local y auditoría en Windows

Transcripción íntegra de las **5 capturas** de comprobación realizadas en los servidores Windows (`172.26.22.130` y `172.26.50.215`, dominio/sufijo `asir.lan`).

---

## Captura 1 · Configuración de red y directivas en `172.26.22.130` (Pág. 21)

```powershell
PS C:\Users\Administrator> ipconfig

Configuración IP de Windows

Adaptador de Ethernet Ethernet:

   Sufijo DNS específico para la conexión. . : asir.lan
   Vínculo: dirección IPv6 local. . . : fe80::88fe:ffb9:adc2:5108%4
   Dirección IPv4. . . . . . . . . . . . . . : 172.26.22.130
   Máscara de subred . . . . . . . . . . . . : 255.255.0.0
   Puerta de enlace predeterminada . . . . . : 172.26.0.1

PS C:\Users\Administrator> net accounts /minpwlen:8 /maxpwage:30 /lockoutthreshold:3 /lockoutduration:15 /lockoutwindow:15
Se ha completado el comando correctamente.

PS C:\Users\Administrator> net accounts
Tiempo antes del cierre forzado:                         Nunca
Duración mín. de contraseña (días):                      0
Duración máx. de contraseña (días):                      30
Longitud mínima de contraseña:                           8
Duración del historial de contraseñas:                   Ninguna
Umbral de bloqueo:                                       3
Duración de bloqueo (minutos):                           15
Ventana de obs. de bloqueo (minutos):                    15
Rol del servidor:                                        SERVIDOR
Se ha completado el comando correctamente.

PS C:\Users\Administrator> secedit /export /cfg "$env:TEMP\secpol.txt"
La tarea se ha completado correctamente.
Consultar el registro %windir%\security\logs\scesrv.log para obtener información detallada.
PS C:\Users\Administrator> Select-String -Path "$env:TEMP\secpol.txt" -Pattern "PasswordComplexity"
```

---

## Captura 2 · Estado previo y posterior en `172.26.50.215` (Pág. 22)

```powershell
PS C:\Users\Administrator> ipconfig

Configuración IP de Windows

Adaptador de Ethernet Ethernet:

   Sufijo DNS específico para la conexión. . : asir.lan
   Vínculo: dirección IPv6 local. . . : fe80::5698:db47:e6e1:5a79%4
   Dirección IPv4. . . . . . . . . . . . . . : 172.26.50.215
   Máscara de subred . . . . . . . . . . . . : 255.255.0.0
   Puerta de enlace predeterminada . . . . . : 172.26.0.1

PS C:\Users\Administrator> net accounts
Tiempo antes del cierre forzado:                         Nunca
Duración mín. de contraseña (días):                      0
Duración máx. de contraseña (días):                      42
Longitud mínima de contraseña:                           0
Duración del historial de contraseñas:                   Ninguna
Umbral de bloqueo:                                       10
Duración de bloqueo (minutos):                           10
Ventana de obs. de bloqueo (minutos):                    10
Rol del servidor:                                        SERVIDOR
Se ha completado el comando correctamente.

PS C:\Users\Administrator> net accounts /minpwlen:8 /maxpwage:30 /lockoutthreshold:3 /lockoutduration:15 /lockoutwindow:15
Se ha completado el comando correctamente.

PS C:\Users\Administrator> net accounts
Tiempo antes del cierre forzado:                         Nunca
Duración mín. de contraseña (días):                      0
Duración máx. de contraseña (días):                      30
Longitud mínima de contraseña:                           8
Duración del historial de contraseñas:                   Ninguna
Umbral de bloqueo:                                       3
Duración de bloqueo (minutos):                           15
Ventana de obs. de bloqueo (minutos):                    15
Rol del servidor:                                        SERVIDOR
Se ha completado el comando correctamente.
```

---

## Captura 3 · Complejidad, auditoría `auditpol` y rechazo de contraseña débil (Pág. 23)

```powershell
PS C:\Users\Administrator> secedit /export /cfg "$env:TEMP\secpol.txt" | Out-Null
PS C:\Users\Administrator> Select-String -Path "$env:TEMP\secpol.txt" -Pattern "PasswordComplexity"

C:\Users\ADMINI~1\AppData\Local\Temp\1\secpol.txt:7:PasswordComplexity = 1

PS C:\Users\Administrator> auditpol /set /subcategory:"Inicio de sesión" /success:enable /failure:enable
El comando se ejecutó correctamente.
PS C:\Users\Administrator> auditpol /get /subcategory:"Inicio de sesión"
Directiva de auditoría del sistema
Categoría o subcategoría                Configuración
Inicio/cierre de sesión
  Inicio de sesión                      Aciertos y errores

PS C:\Users\Administrator> $ClaveMala = ConvertTo-SecureString "12345" -AsPlainText -Force
PS C:\Users\Administrator> New-LocalUser -Name "usuario_prueba" -Password $ClaveMala
New-LocalUser : Se produjo una excepción de tipo 'Microsoft.PowerShell.Commands.InvalidPasswordException'.
En línea: 1 Carácter: 1
+ New-LocalUser -Name "usuario_prueba" -Password $ClaveMala
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidArgument: (:) [New-LocalUser], InvalidPasswordException
    + FullyQualifiedErrorId : InvalidPassword,Microsoft.PowerShell.Commands.NewLocalUserCommand
```

---

## Captura 4 · Evento `4625` — Error de inicio de sesión (Pág. 24)

```text
Id      : 4625
Message : Error de una cuenta al iniciar sesión.

          Sujeto:
            Id. de seguridad:        S-1-0-0
            Nombre de cuenta:        -
            Dominio de cuenta:       -
            Id. de inicio de sesión: 0x0

          Tipo de inicio de sesión:  3

          Cuenta con error de inicio de sesión:
            Id. de seguridad:        S-1-0-0
            Nombre de cuenta:        Administrador
            Dominio de cuenta:       -

          Información de error:
            Motivo del error:        Nombre de usuario desconocido o contraseña incorrecta
            Estado:                  0xC000006D
            Subestado:               0xC0000064

          Información de proceso:
            Id. de proceso del autor de la llamada: 0x0
            Nombre de proceso del autor de la llamada: -

          Información de red:
            Nombre de estación de trabajo: pc215
            Dirección de red de origen:    172.26.18.189
            Puerto de origen:              0

          Información de autenticación detallada:
            Proceso de inicio de sesión:   NtLmSsp
            Paquete de autenticación:      NTLM
            Servicios transitados:         -
            Nombre de paquete (solo NTLM): -
            Longitud de clave:             0
```

---

## Captura 5 · Evento `4624` — Inicio de sesión correcto (Pág. 25)

```text
TimeCreated  : 21/10/2026 10:50:44
ProviderName : Microsoft-Windows-Security-Auditing
Id           : 4624
Message      : Se inició sesión correctamente en una cuenta.

               Firmante:
                 Id. de seguridad:        S-1-5-18
                 Nombre de cuenta:        GOKU$
                 Dominio de cuenta:       WORKGROUP
                 Id. de inicio de sesión: 0x3E7

               Información de inicio de sesión:
                 Tipo de inicio de sesión:     5
                 Modo de administrador restringido: -
                 Credential Guard remota:     -
                 Cuenta virtual:              No
                 Token elevado:               Sí

               Nivel de suplantación:         Suplantación

               Nuevo inicio de sesión:
                 Id. de seguridad:        S-1-5-18
                 Nombre de cuenta:        SYSTEM
                 Dominio de cuenta:       NT AUTHORITY
                 Id. de inicio de sesión: 0x3E7
                 Inicio de sesión vinculado: 0x0
                 GUID de inicio de sesión: {00000000-0000-0000-0000-000000000000}

               Información de proceso:
                 Id. de proceso:          0x30c
                 Nombre de proceso:       C:\Windows\System32\services.exe

               Información de autenticación detallada:
                 Proceso de inicio de sesión:   Advapi
                 Paquete de autenticación:      Negotiate
                 Longitud de clave:             0
```
