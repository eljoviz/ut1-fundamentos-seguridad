# Evidencias P6 · Protección del gestor de arranque GRUB

Transcripción de la captura en VirtualBox sobre la máquina virtual **`Debian13 plantilla manolo clo`** (Pág. 32).

```text
  Arrancando «Debian GNU/Linux»

Introduzca el nombre de usuario:
_
```

### Interpretación
- Al intentar acceder a la edición de parámetros del kernel (`e`) o a la consola de GRUB (`c`), el gestor exige el superusuario definido en `/etc/grub.d/40_custom` (`set superusers="admin"`) y la contraseña cifrada con `password_pbkdf2`.
- El arranque normal sigue funcionando sin clave gracias a `--unrestricted` en `/etc/grub.d/10_linux`.
