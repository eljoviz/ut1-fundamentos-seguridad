#!/usr/bin/env bash
# P9 · Cifrado de volúmenes con LUKS2 + LVM + Keyfile + Backup de cabecera
# ADVERTENCIA: Este script destruye los datos del disco indicado (por defecto /dev/sdb).
# Ejecutar únicamente en una VM de laboratorio tras tomar una instantánea.
set -euo pipefail

DISK="${1:-/dev/sdb}"
PART="${DISK}1"
MAPPER_NAME="datos_cifrados"
VG_NAME="vg_seguro"
LV_NAME="lv_proyectos"
LV_SIZE="1G"
MOUNT_POINT="/srv/proyectos"
KEY_DIR="/etc/cryptsetup-keys.d"
KEY_FILE="${KEY_DIR}/${MAPPER_NAME}.key"
HEADER_BACKUP="/root/$(basename "$PART")-cabecera.img"

if [[ $EUID -ne 0 ]]; then
  echo "Error: este script debe ejecutarse como root (sudo)." >&2
  exit 1
fi

echo "ATENCIÓN: Se va a particionar y cifrar ${DISK} (${PART})."
read -r -p "Escribe 'SI' para continuar: " CONFIRM
if [[ "$CONFIRM" != "SI" ]]; then
  echo "Operación cancelada."
  exit 1
fi

echo "[1/7] Creando tabla GPT y partición en ${DISK}..."
parted -s "$DISK" mklabel gpt mkpart datos 1MiB 100%
partprobe "$DISK" || true
sleep 1

echo "[2/7] Formateando ${PART} con LUKS2 (introduce passphrase inicial)..."
cryptsetup luksFormat --type luks2 "$PART"
cryptsetup luksDump "$PART"

echo "[3/7] Abriendo contenedor LUKS como ${MAPPER_NAME}..."
cryptsetup open "$PART" "$MAPPER_NAME"

echo "[4/7] Creando pila LVM (${VG_NAME}/${LV_NAME}) y sistema de archivos ext4..."
pvcreate "/dev/mapper/${MAPPER_NAME}"
vgcreate "$VG_NAME" "/dev/mapper/${MAPPER_NAME}"
lvcreate -L "$LV_SIZE" -n "$LV_NAME" "$VG_NAME"
mkfs.ext4 "/dev/${VG_NAME}/${LV_NAME}"

mkdir -p "$MOUNT_POINT"
mount "/dev/${VG_NAME}/${LV_NAME}" "$MOUNT_POINT"

echo "[5/7] Generando keyfile y añadiéndolo al keyslot..."
install -d -m 700 "$KEY_DIR"
dd if=/dev/urandom of="$KEY_FILE" bs=64 count=1 status=none
chmod 400 "$KEY_FILE"
cryptsetup luksAddKey "$PART" "$KEY_FILE"

echo "[6/7] Realizando copia de seguridad de cabecera LUKS en ${HEADER_BACKUP}..."
cryptsetup luksHeaderBackup "$PART" --header-backup-file "$HEADER_BACKUP"

echo "[7/7] Verificación final (lsblk -f):"
lsblk -f "$DISK"

UUID_PART="$(blkid -s UUID -o value "$PART")"
echo ""
echo "Añade estas líneas manualmente si deseas montaje automático al arranque:"
echo "  /etc/crypttab -> ${MAPPER_NAME} UUID=${UUID_PART} ${KEY_FILE} luks,nofail"
echo "  /etc/fstab    -> /dev/mapper/${VG_NAME}-${LV_NAME} ${MOUNT_POINT} ext4 defaults,nofail 0 2"
