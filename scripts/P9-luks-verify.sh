#!/usr/bin/env bash
# P9 · Script de comprobación no destructiva para volumen LUKS2 + LVM
# Verifica cabecera LUKS, keyslots activos, pila LVM, montaje y entradas en crypttab/fstab.
set -euo pipefail

PART="${1:-/dev/sdb1}"
MAPPER_NAME="datos_cifrados"
MOUNT_POINT="/srv/proyectos"

echo "=== 1. Comprobación de dispositivo y formato LUKS2 ($PART) ==="
if [[ -b "$PART" ]]; then
  sudo cryptsetup isLuks "$PART" && echo "OK: $PART es un volumen LUKS válido."
  sudo cryptsetup luksDump "$PART" | grep -E "Version:|Cipher|Hash|Keyslots:" || true
else
  echo "AVISO: El dispositivo $PART no existe en este equipo."
fi

echo ""
echo "=== 2. Estado del mapeo dm-crypt ($MAPPER_NAME) ==="
if [[ -b "/dev/mapper/${MAPPER_NAME}" ]]; then
  sudo cryptsetup status "$MAPPER_NAME"
else
  echo "AVISO: /dev/mapper/${MAPPER_NAME} no está abierto."
fi

echo ""
echo "=== 3. Pila de bloques y puntos de montaje (lsblk -f) ==="
lsblk -f

echo ""
echo "=== 4. Comprobación de montaje en $MOUNT_POINT ==="
if mountpoint -q "$MOUNT_POINT"; then
  df -h "$MOUNT_POINT"
else
  echo "AVISO: $MOUNT_POINT no está montado actualmente."
fi

echo ""
echo "=== 5. Entradas relacionadas en /etc/crypttab y /etc/fstab ==="
grep -E "$MAPPER_NAME" /etc/crypttab 2>/dev/null || echo "Sin entrada en /etc/crypttab"
grep -E "$MOUNT_POINT" /etc/fstab 2>/dev/null || echo "Sin entrada en /etc/fstab"
