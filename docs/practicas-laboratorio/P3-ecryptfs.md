# P3 · Cifrado de una carpeta con eCryptfs (CE g · optativa)

> **Nota:** La práctica principal de cifrado en reposo es **P9 (LUKS)**; P3 se mantiene como contraste o refuerzo de trabajo autónomo.

## Objetivo
Cifrar la carpeta de datos del usuario para que, ante robo/pérdida del equipo o arranque con Live CD, los datos sean ilegibles.

## Procedimiento

```bash
# Instalación
sudo apt install ecryptfs-utils

# Crear carpeta cifrada privada (~/Private)
ecryptfs-setup-private

# Cerrar sesión y volver a entrar; montar/desmontar manualmente:
ecryptfs-mount-private
ecryptfs-umount-private

# Para cifrar el directorio personal completo de un usuario existente:
sudo ecryptfs-migrate-home -u usuario
```

## Evidencia esperada
Mostrar que, con la carpeta desmontada (o vista desde otro sistema), el contenido aparece cifrado; y que una vez montada es legible.
