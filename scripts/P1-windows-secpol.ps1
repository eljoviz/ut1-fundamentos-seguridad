# P1 · Directivas de seguridad local y auditoría en Windows (PowerShell)
# Ejecutar como Administrador en máquina virtual de laboratorio.

# 1. Configurar política de contraseñas y bloqueo de cuentas
net accounts /minpwlen:8 /maxpwage:30 /lockoutthreshold:3 /lockoutduration:15 /lockoutwindow:15
net accounts

# 2. Verificar PasswordComplexity exportando la directiva local
$secpolPath = Join-Path $env:TEMP "secpol.txt"
secedit /export /cfg $secpolPath | Out-Null
Select-String -Path $secpolPath -Pattern "PasswordComplexity"

# 3. Habilitar auditoría de inicios de sesión (correctos y erróneos)
auditpol /set /subcategory:"Inicio de sesión" /success:enable /failure:enable
auditpol /get /subcategory:"Inicio de sesión"

# 4. Prueba de rechazo por contraseña débil (debe fallar con InvalidPasswordException)
# $ClaveMala = ConvertTo-SecureString "12345" -AsPlainText -Force
# New-LocalUser -Name "usuario_prueba" -Password $ClaveMala
