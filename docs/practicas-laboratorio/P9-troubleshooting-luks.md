# P9 (Anexo) · Resolución de problemas y arquitectura interna de LUKS2

Guía técnica de diagnóstico, recuperación ante fallos y buenas prácticas para volúmenes **LUKS2 + LVM** en Debian/Ubuntu.

---

## 1. Parámetros criptográficos por defecto en LUKS2

| Parámetro | Valor habitual en Debian 13 | Función |
| :--- | :--- | :--- |
| **Cifrado de bloque** | `aes-xts-plain64` (clave 512 bits efectiva = 2×256 bits) | Cifrado simétrico por sector resistente a ataques de manipulación de bloques |
| **Función KDF** | `argon2id` | Derivación de clave resistente a fuerza bruta en GPU/ASIC (consume memoria + CPU) |
| **Hash de integridad** | `sha256` | Verificación de integridad de cabeceras y *digests* |
| **Metadatos** | JSON + áreas binarias redundantes | LUKS2 almacena dos copias de metadatos para tolerar cortes durante actualizaciones |

---

## 2. Prevención de bloqueos en el arranque (`/etc/crypttab` y `/etc/fstab`)

Si el disco secundario (`/dev/sdb1`) no está conectado o falla la clave durante el arranque, `systemd` puede detener el inicio del sistema en modo emergencia (*emergency shell*).

Para evitarlo en volúmenes **no críticos para el arranque del SO** (como `/srv/proyectos`):
- En `/etc/crypttab`: incluir `luks,nofail,x-systemd.device-timeout=10`.
- En `/etc/fstab`: incluir `defaults,nofail,x-systemd.device-timeout=10`.

---

## 3. Escenarios de fallo y recuperación

### Caso A: Error `"Device datos_cifrados already exists"` al abrir con `cryptsetup open`
- **Causa:** El mapeo ya estaba abierto o quedó huérfano tras un desmontaje incompleto.
- **Solución:**
  ```bash
  sudo cryptsetup status datos_cifrados
  # Si no está montado y se desea cerrar limpiamente:
  sudo vgchange -an vg_seguro
  sudo cryptsetup close datos_cifrados
  ```

### Caso B: La cabecera LUKS se ha dañado y no reconoce ninguna passphrase
- **Causa:** Sobreescritura accidental de los primeros sectores del dispositivo (`/dev/sdb1`).
- **Solución (usando la copia de seguridad creada en P9):**
  ```bash
  sudo cryptsetup luksHeaderRestore /dev/sdb1 --header-backup-file /root/sdb1-cabecera.img
  ```

### Caso C: Cambio o revocación de una clave comprometida
- **Cambiar una passphrase existente:**
  ```bash
  sudo cryptsetup luksChangeKey /dev/sdb1
  ```
- **Eliminar un *keyslot* concreto tras verificar con `luksDump`:**
  ```bash
  sudo cryptsetup luksDump /dev/sdb1
  sudo cryptsetup luksKillSlot /dev/sdb1 1
  ```

### Caso D: Redimensionar el volumen lógico cifrado (`lv_proyectos`)
Si se amplía el disco virtual o hay espacio libre en `vg_seguro`:
```bash
sudo lvextend -r -L +500M /dev/vg_seguro/lv_proyectos
```
La opción `-r` redimensiona automáticamente el sistema de archivos `ext4` en caliente.
