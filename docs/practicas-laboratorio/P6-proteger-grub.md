# P6 · Proteger el gestor de arranque GRUB (CE h)

## Objetivo
Impedir la edición de entradas de arranque y el acceso a la consola de GRUB sin contraseña.

## Procedimiento

1. Generar el hash PBKDF2 de la contraseña:
   ```bash
   grub-mkpasswd-pbkdf2
   ```
2. Definir superusuario y hash en `/etc/grub.d/40_custom` (ver [config/p6-grub-40_custom.example](../../config/p6-grub-40_custom.example)):
   ```text
   set superusers="admin"
   password_pbkdf2 admin grub.pbkdf2.sha512.<hash_generado>
   ```
3. Permitir arranque normal sin clave añadiendo `--unrestricted` en las líneas `menuentry` de `/etc/grub.d/10_linux`.
4. Aplicar los cambios:
   ```bash
   sudo update-grub
   ```
5. **Demostración de bypass con Live CD:** comprobar que con acceso físico y un Live USB se puede eludir la protección de GRUB si el disco no está cifrado (justificando así el cifrado completo de disco/volúmenes de **P9**).

## Comprobación en captura
En la VM `Debian13 plantilla manolo clo`, al intentar editar la entrada de GRUB (`Arrancando «Debian GNU/Linux»`) el sistema solicita autenticación:
```text
Introduzca el nombre de usuario:
```
