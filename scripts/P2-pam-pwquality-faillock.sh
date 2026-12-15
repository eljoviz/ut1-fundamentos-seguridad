#!/usr/bin/env bash
# P2 · Política de contraseñas en Linux con PAM (pwquality, login.defs, faillock)
# Uso: revisar antes de ejecutar con sudo en VM Debian/Ubuntu de laboratorio.
set -euo pipefail

echo "[1/4] Instalando libpam-pwquality..."
sudo apt-get update
sudo apt-get install -y libpam-pwquality

echo "[2/4] Aplicando configuración en /etc/security/pwquality.conf..."
sudo tee /etc/security/pwquality.conf > /dev/null <<'EOF'
minlen = 8
minclass = 3
usercheck = 1
maxrepeat = 3
difok = 3
enforce_for_root
EOF

echo "[3/4] Configurando /etc/security/faillock.conf..."
sudo tee /etc/security/faillock.conf > /dev/null <<'EOF'
deny = 3
unlock_time = 900
EOF

echo "[4/4] Recordatorio manual:"
echo "  - Verificar PASS_MAX_DAYS 30 en /etc/login.defs"
echo "  - Ejecutar: sudo chage -M 30 <usuario>"
echo "  - Añadir pam_faillock.so en /etc/pam.d/common-auth según P2-politica-pam-linux.md"
